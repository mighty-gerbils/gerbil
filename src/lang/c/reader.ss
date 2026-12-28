;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; what reads the body of a module with #lang :c
;;;
;;; The text goes through the preprocessor of the C compiler, $CC or cc, and then to the parser.
(import (only-in :gerbil/expander raise-syntax-error current-module-reader-path)
        :std/error
        :std/text/parsec
        :std/C/parser
        ./compiler)
(export read-module-body preprocess c-imports)

(def (read-module-body port)
  (let* ((path (current-module-reader-path))
         (text (read-line port #f))
         (text (if (eof-object? text) "" text)))
    (parameterize ((c-source-path path) (found-attributes (box [])))
      (let* ((text (preprocess text path))
             (unit (try (parse-c text)
                        (catch (ParsecError? e)
                          (raise-syntax-error #f (Error-message e) (at-location (ParsecError-location e) 'C))))))
        (check-attributes unit (unbox (found-attributes)))
        (compile-module unit (c-imports text))))))

;; Macros of glibc that are only there to be faster are off, as they use what is within it
(def preprocessor-arguments
  '("-E" "-x" "c" "-D__GERBIL__=1" "-D__NO_CTYPE" "-D_FORTIFY_SOURCE=0" "-U__OPTIMIZE__" "-w"))

;; The first line was the one of #lang
(def (preprocess text path)
  (let* ((directory (path-directory path))
         (process (open-process
                   [path: (getenv "CC" "cc")
                    arguments: [preprocessor-arguments ... "-I" (if (string-empty? directory) "." directory) "-"]
                    stdin-redirection: #t stdout-redirection: #t stderr-redirection: #f
                    char-encoding: 'UTF-8]))
         (writer (spawn-thread
                  (lambda ()
                    (write-string (string-append "#line 2 " (object->string path) "\n" text "\n") process)
                    (close-output-port process))))
         (result (read-line process #f)))
    (thread-join! writer)
    (let (status (process-status process))
      (close-port process)
      (unless (eqv? status 0)
        (raise-syntax-error #f "the preprocessor failed" path status)))
    (if (eof-object? result) "" result)))

;; The forms after #pragma gerbil, such as (import "other.c"), in what the preprocessor gave: so not from an #if that's false or a
;; comment, but also from the headers. It writes each on a line of its own, with one space between the words.
(def (c-imports text)
  (let (prefix "#pragma gerbil ")
    (append-map
     (lambda (line)
       (if (string-prefix? prefix line)
         (map (match <>
                (['import . specs] ['c%import specs ...])
                (form (raise-syntax-error #f "only (import ...) can be after #pragma gerbil" form)))
              (call-with-input-string (substring line (string-length prefix) (string-length line))
                (cut read-all <> read)))
         []))
     (string-split text #\newline))))
(def (append-map f lst) (foldr (lambda (x rest) (append (f x) rest)) [] lst))
