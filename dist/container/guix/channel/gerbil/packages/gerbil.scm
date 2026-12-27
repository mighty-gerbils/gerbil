;;; Gerbil for GNU Guix: see dist/container/guix/README.md.
;;; release.sh there changes the version and the checksum.

(define-module (gerbil packages gerbil)
  #:use-module (gnu packages base)
  #:use-module (gnu packages bash)
  #:use-module (gnu packages commencement)
  #:use-module (gnu packages compression)
  #:use-module (gnu packages linux)
  #:use-module (gnu packages pkg-config)
  #:use-module (gnu packages sqlite)
  #:use-module (gnu packages tls)
  #:use-module (guix base16)
  #:use-module (guix build-system gnu)
  #:use-module (guix download)
  #:use-module (guix gexp)
  #:use-module ((guix licenses) #:prefix license:)
  #:use-module (guix packages)
  #:use-module (guix utils))

(define-public gerbil
  (package
    (name "gerbil")
    (version "0.19")
    (source
     (origin
       (method url-fetch)
       ;; It has Gambit and the versions of both, so the build needs no Git.
       (uri (string-append "https://git.cons.io/mighty-gerbils/gerbil"
                           "/releases/download/v" version
                           "/gerbil-v" version ".tar.gz"))
       (sha256
        (base16-string->bytevector
         "be3a05dca0c354d45171256ae23c87b23911a350b17f1ee8fe0cca1e74a592de"))))
    (build-system gnu-build-system)
    (arguments
     (list
      #:configure-flags
      #~(list "--enable-targets=js"
              ;; Not '-march=native'.
              "--enable-march="
              ;; Otherwise it depends on the memory of the machine.
              #$@(if (target-x86-64?)
                     #~("--enable-c-entries=32")
                     #~()))
      #:phases
      #~(modify-phases %standard-phases
          (delete 'bootstrap)
          (add-after 'unpack 'fix-paths
            (lambda* (#:key inputs #:allow-other-keys)
              ;; The compiler and std/make run commands with it.
              (substitute* '("src/gerbil/compiler/driver.ss"
                             "src/bootstrap/gerbil/compiler/driver~0.scm"
                             "src/std/make.ss")
                (("/bin/sh")
                 (search-input-file inputs "/bin/sh")))
              ;; And these other programs, so that users don't need them.
              (let ((flock (search-input-file inputs "/bin/flock"))
                    (tool (lambda (name)
                            (search-input-file
                             inputs (string-append "/bin/" name)))))
                (substitute* "src/gerbil/compiler/driver.ss"
                  (("command -v flock") (string-append "command -v " flock))
                  (("\\(\"flock\"\\)") (string-append "(\"" flock "\")"))
                  (("rm -f ") (string-append (tool "rm") " -f "))
                  (("mv -f ") (string-append (tool "mv") " -f ")))
                (substitute* "src/std/make.ss"
                  (("command -v flock") (string-append "command -v " flock))
                  (("set -- flock") (string-append "set -- " flock))
                  (("^mkdir -p ") (string-append (tool "mkdir") " -p "))
                  (("\\[\"env\"") (string-append "[\"" (tool "env") "\"")))
                (substitute* "src/tools/gxpkg.ss"
                  (("\\[\"rm\"") (string-append "[\"" (tool "rm") "\""))))
              ;; These run during the build, with the gxi that it makes.
              (substitute* (find-files "src" "^build.*\\.ss$")
                (("^#!/usr/bin/env gxi")
                 (string-append "#!" (getcwd) "/build/bin/gxi")))))
          (add-before 'configure 'set-environment
            (lambda _
              (setenv "CC" #$(cc-for-target))
              (setenv "HOME" (getcwd))))
          (replace 'build
            (lambda* (#:key parallel-build? #:allow-other-keys)
              ;; Every compilation needs gigabytes; it is not make's -j.
              (setenv "GERBIL_BUILD_CORES"
                      (if parallel-build?
                          (number->string (min 4 (parallel-job-count)))
                          "1"))
              (invoke "./build.sh")))
          ;; The tests of the sources need a network, servers and a terminal.
          (delete 'check)
          (add-after 'install 'finish-installation
            (lambda* (#:key inputs #:allow-other-keys)
              (let ((home (string-append #$output "/v" #$version)))
                ;; Gambit's scripts that run the compiler use sed and grep.
                (substitute* (find-files (string-append home "/bin")
                                         "^gambuild-")
                  (("^#!.*" shebang)
                   (string-append
                    shebang "PATH=\"${PATH:+$PATH:}"
                    (dirname (search-input-file inputs "/bin/sed")) ":"
                    (dirname (search-input-file inputs "/bin/grep")) "\"\n")))
                ;; The strip phase doesn't know the directories in there.
                (for-each (lambda (file)
                            (invoke "strip" "--strip-debug" file))
                          (cons (string-append home "/bin/gerbil")
                                (find-files (string-append home "/lib")
                                            "\\.o[0-9]+$"))))))
          (add-after 'finish-installation 'check-installed
            (lambda* (#:key tests? #:allow-other-keys)
              (when tests?
                (let ((bin (string-append #$output "/bin"))
                      (directory (string-append (getcwd) "/../check")))
                  (mkdir-p directory)
                  (with-directory-excursion directory
                    (setenv "GERBIL_PATH" (string-append directory "/.gerbil"))
                    (call-with-output-file "hello.ss"
                      (lambda (port)
                        (for-each
                         (lambda (form) (write form port)
                                          (newline port))
                         '((import :std/crypto/digest :std/db/db
                                   :std/db/interface :std/db/sqlite
                                   :std/encoding/zlib :std/net/ssl)
                           (export main)
                           (def (main . args)
                             (let (db (new-db (sqlite-open ":memory:")))
                               (let ((text (string->utf8 "gerbil"))
                                     (rows (DB-query db "SELECT 6 * 7" (list))))
                                 (DB-close db)
                                 (displayln "hello "
                                            (u8vector-length (sha256 text))
                                            " " (utf8->string
                                                 (uncompress (compress text)))
                                            " " (car rows)))))))))
                    (invoke (string-append bin "/gerbil") "version")
                    (invoke (string-append bin "/gxc")
                            "-exe" "-o" "hello" "hello.ss")
                    (invoke "sh" "-c"
                            "test \"$(./hello)\" = 'hello 32 gerbil 42'")))))))))
    (native-inputs (list pkg-config))
    (inputs (list bash-minimal coreutils-minimal grep sed util-linux))
    ;; gxc compiles and links C.
    (propagated-inputs
     (list gcc-toolchain openssl pkg-config sqlite zlib))
    (supported-systems '("x86_64-linux" "aarch64-linux"))
    (home-page "https://cons.io")
    (synopsis "Meta-dialect of Scheme with post-modern features")
    (description
     "Gerbil is an opinionated dialect of Scheme designed for Systems
Programming, with a state of the art macro and module system on top of the Gambit
runtime.  The macro system is based on quote-syntax, and provides the full
meta-syntactic tower with a native implementation of syntax-case.  It also
provides a full-blown module system, similar to PLT Scheme's (sorry, Racket)
modules.  The main difference from Racket is that Gerbil modules are single
instantiation, supporting high performance ahead of time compilation and compiled
macros.  It compiles to C and to JavaScript.")
    ;; BSD-3 for std/net/waf/libinjection
    (license (list license:lgpl2.1 license:asl2.0 license:bsd-3))))
