#!/usr/bin/env gxi
;; -*- Gerbil -*-

(import :gerbil/compiler)

;; Model 29 (`inv_CompiledMakeFallbackWhenStale`): use native compiled `:std/make`
;; and `:std/build-config` only when their compiled artifacts and shared bundle
;; exist and are strictly fresh against every bootstrap source they depend on;
;; otherwise fall back to source-interpreted `build-std.ss`.
(def (compiled-make-fresh? srcdir libdir)
  (let ((make-ssi (path-expand "std/make.ssi" libdir))
        (make-scm (path-expand "std/make.scm" libdir))
        (cfg-ssi  (path-expand "std/build-config.ssi" libdir))
        (cfg-scm  (path-expand "std/build-config.scm" libdir))
        (nurs-ssi (path-expand "std/sync/nursery.ssi" libdir))
        (bundle   (path-expand "libgerbil-std.o1" libdir)))
    (and (file-exists? make-ssi)
         (file-exists? make-scm)
         (file-exists? cfg-ssi)
         (file-exists? cfg-scm)
         (file-exists? nurs-ssi)
         (file-exists? bundle)
         (not (file-newer? make-ssi bundle))
         (not (file-newer? cfg-ssi bundle))
         (not (file-newer? nurs-ssi bundle))
         (not (ormap (lambda (rel)
                       (let (core-ssi (path-expand rel libdir))
                         (and (file-exists? core-ssi)
                              (file-newer? core-ssi make-ssi))))
                     '("gerbil/core.ssi"
                       "gerbil/runtime.ssi"
                       "gerbil/expander.ssi"
                       "gerbil/compiler.ssi"
                       "gerbil/compiler/base.ssi"
                       "gerbil/compiler/driver.ssi")))
         (not (ormap (lambda (rel)
                       (let (src (path-expand rel srcdir))
                         (and (file-exists? src)
                              (file-newer? src make-ssi))))
                     '("make.ss"
                       "build-config.ss"
                       "build-features.ss"
                       "sync/nursery.ss"
                       "sync/completion.ss"
                       "sync/channel.ss"
                       "sync/atomic.ss"
                       "sync/mutex-guard.ss"
                       "sync/threads.ss"))))))

(def (build-stdlib)
  (def srcdir (path-normalize (path-directory (this-source-file))))
  (def libdir (path-expand "lib" (getenv "GERBIL_BUILD_PREFIX" (gerbil-home))))
  (def fast? (compiled-make-fresh? srcdir libdir))

  (let (gambit-sharp
        (path-expand "lib/_gambit#.scm"
                     (getenv "GERBIL_BUILD_PREFIX" (gerbil-home))))
    (eval `(begin-foreign (include ,gambit-sharp))))

  ;; Use compiled :std/make from `libdir` BEFORE adding `srcdir` to load-path
  ;; (avoiding ~2.9s source expansion on incremental stdlib builds); fall back
  ;; to source bootstrap when stale or cold.
  (if fast?
    (begin
      (gx#import-module (path-expand "build-std-fast.ss" srcdir) #t #t)
      ((eval 'std/build-std-fast#build)
       srcdir: srcdir libdir: libdir
       debug: (if (getenv "GERBIL_BUILD_DEBUG" #f) #t 'loc)
       target: (string->symbol (getenv "GERBIL_BUILD_TARGET" "C"))))
    (begin
      (add-load-path! srcdir)
      (gx#import-module "build-std.ss" #t #t)
      ((eval 'std/build-std#build)
       srcdir: srcdir libdir: libdir
       debug: (if (getenv "GERBIL_BUILD_DEBUG" #f) #t 'loc)
       target: (string->symbol (getenv "GERBIL_BUILD_TARGET" "C"))))))

(match (cddr (command-line))
  (["--emit-native" path]
   (call-with-compilation-output path build-stdlib))
  (["--compile-native" path]
   (execute-compilation-output path))
  (else (build-stdlib)))
