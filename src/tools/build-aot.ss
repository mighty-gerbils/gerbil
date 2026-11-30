#!/usr/bin/env gxi
;; -*- Gerbil -*-
;; Build native AOT Gerbil tools (gxpkg, gxtags, gxtest) with the Gerbil
;; runtime intact so they can load modules and sources at run time.
(import :gerbil/compiler
        :gerbil/expander
        :std/build-config
        :std/make)

(def aot-tools
  '("gxpkg" "gxtags" "gxtest"))

(def aot-cc-options
  (append-options
    (cppflags "libssl" "")
    (cppflags "libcrypto" "")
    (if config-enable-zlib (cppflags "zlib" "") "")
    "-Wno-discarded-qualifiers"
    "-Wno-deprecated-declarations"
    "-Wno-implicit-function-declaration"))

(def aot-ld-options
  (append-options
    (ldflags "libssl" "-lssl")
    (ldflags "libcrypto" "-lcrypto")
    (if config-enable-zlib (ldflags "zlib" "-lz") "")))

(def (aot-tool tool)
  [exe: tool
   "-cc-options" aot-cc-options
   "-ld-options" aot-ld-options])

(def (main . args)
  (unless (null? args)
    (error "unexpected arguments" args))
  (let* ((srcdir (current-directory))
         (build-prefix (getenv "GERBIL_BUILD_PREFIX" (gerbil-home)))
         (libdir (path-expand "lib" build-prefix))
         (bindir (path-expand "bin" build-prefix)))
    (displayln ">>> Building AOT tools " (string-join aot-tools " "))
    (let (staging
          (create-temporary-directory
           [path: (path-expand ".aot-tool" bindir) permissions: #o700]))
      (unwind-protect
        (begin
          (make (map aot-tool aot-tools)
            srcdir: srcdir
            libdir: libdir
            bindir: staging
            force: #f
            debug: #f)
          (for-each
            (lambda (tool)
              (rename-file (path-expand tool staging)
                           (path-expand tool bindir) #t))
            aot-tools))
        (delete-file-or-directory staging #t)))))
