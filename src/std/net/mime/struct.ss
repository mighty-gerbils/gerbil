(import (for-syntax :std/string/misc
                    :std/text/rx))
(export #t)

;;* Mime Types

(defstruct mime-type
  ((name       : :string)
   (extensions : (List :string)))
  transparent: #t
  constructor: :init!)

(defmethod {:init! mime-type}
  (lambda (self name . exts)
    (set! self.name name)
    (set! self.extensions exts)))

(definstance MimeTable (Table :string mime-type))

(def mime-types (:> MimeTable (make-hash-table-string)))
(def mime-extensions (:> MimeTable (make-hash-table-string)))

(def (add-mime-type name . exts)
  => mime-type
  (let (mt (apply make-mime-type name exts) : mime-type)
    (mime-types.set! mt.name mt)
    (for-each (lambda (ext) (mime-extensions.set! ext mt)) exts)
    mt))

(defsyntax (define-mime-types stx)
  (def (read-mime.types (path "/etc/mime.types") (make list))
    (def (tylin? line) (not (or (equal? "" line) (equal? (string-ref line 0) #\#))))
    (def row (compile-rx "([^\t]*)(.*)"))
    (def (maker line)
      (with ([_ name extensions] (rx-search row line))
        (apply make name (string-split (string-trim extensions) #\space))))
    (map maker (filter tylin? (read-file-string-list path))))

  (syntax-case stx ()
    ((macro filename rest ...)
     (stx-string? #'filename)
     (let* ((file (stx-e #'filename))
            (path (source-location-path (AST-locat stx)))
            (dir (if path (path-directory path) (current-directory)))
            (lst (read-mime.types (path-expand file dir))))
       ;; a vector: node can't parse the JavaScript of such a long list
       (with-syntax ((mts (list->vector lst)))
	 #'(begin (vector-for-each (cut apply add-mime-type <>)
				   'mts)
		  (macro rest ...)))))
    ((macro (name exts ...) rest ...)
     #'(begin (add-mime-type name exts ...)
	      (macro rest ...)))
    ((_) #'(void))))
