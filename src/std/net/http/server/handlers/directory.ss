;;; -*- Gerbil -*-
;;; © vyzo
;;; directory handlers
(import :std/error
        :std/interface
        :std/io
        :std/os/error
        ../interface
        ../status
        ./empty
        ./file)
(export new-directory-handler
        new-directory-listing-handler)

(defstruct directory-handler
  ((path :- :string) ; the directory path
   (rpath :- :string) ; the base request path
   (rpath/ :- :string))) ; that base request path with trailing slash

(def (new-directory-handler (rpath : :string) (path : :string))
  => RequestHandler
  (RequestHandler
   (make-directory-handler path rpath (string-append rpath "/"))))

(def (new-directory-listing-handler (path : :string))
  => RequestHandler
  (TODO new-directory-listing-handler))

(def +enotdir-message+ (strerror ENOTDIR))

(def (not-found-os-error? e)
  (or (no-such-file-or-directory-exception? e)
      (and (os-exception? e)
           (let ((code (os-exception-code e)))
             (and (fixnum? code)
                  (equal? (err-code->string code) +enotdir-message+))))))

(implement RequestHandler
  (directory-handler
   (handle-request!
    (lambda (self req res)
      (def (serve-file path)
        (using (handler (new-file-handler path) : RequestHandler)
          (handler.handle-request! req res)))
      (def (serve-dir path)
        (let (index (path-expand "index.html" path))
          (if (file-exists? index)
            (serve-file index)
            (forbidden))))
      (def (forbidden)
        (using (handler Forbidden-handler : RequestHandler)
          (handler.handle-request! req res)))
      (def (not-found)
        (using (handler Not-Found-handler : RequestHandler)
          (handler.handle-request! req res)))

      (let (rpath req.url.path)
        (if (or (equal? self.rpath rpath)
                (equal? self.rpath/ rpath))
          (serve-dir self.path)
          (let* ((subpath (substring rpath (fx1+ (string-length self.rpath)) (string-length rpath)))
                 (target (try (path-normalize subpath #f self.path)
                              (catch (e) #f))))
            (let (info (and target
                            (with-catch
                             (lambda (e)
                               (if (not-found-os-error? e)
                                 #f
                                 (raise e)))
                             (lambda () (file-info target)))))
              (if info
                (case (file-info-type info)
                  ((regular)
                   (serve-file target))
                  ((directory)
                   (serve-dir target))
                  (else
                   (forbidden)))
                (not-found))))))))))
