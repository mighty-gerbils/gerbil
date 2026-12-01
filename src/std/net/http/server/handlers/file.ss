;;; -*- Gerbil -*-
;;; © vyzo
;;; file handlers
(import :std/error
        :std/interface
        :std/io
        :std/io/bio/cache
        :std/net/mime/file
        :std/os/error
        ../interface
        ../status
        ./empty)
(export new-file-handler
        new-caching-file-handler)

(def cache-threshold 32768)

(defstruct file-handler
  ((path :- :string)))

(defstruct (caching-file-handler file-handler)
  ((cache :- :u8vector)
   (ts    :- :flonum)
   (mx    :- :mutex)))

(def (new-file-handler (path : :string))
  => RequestHandler
  (RequestHandler
   (make-file-handler path)))

(def (new-caching-file-handler (path : :string))
  => RequestHandler
  (RequestHandler
   (make-caching-file-handler path #f #f (make-mutex 'caching-file-handler))))

(def (content-type (path : :string))
  => :pair
  (cons "Content-Type" (mime-file-type path)))

(def +enotdir-message+ (strerror ENOTDIR))

(def (file-not-found-error? e)
  (or (no-such-file-or-directory-exception? e)
      (and (OSError? e)
           (let ((errno (OSError-errno e)))
             (or (eqv? errno ENOENT)
                 (eqv? errno ENOTDIR))))
      (and (os-exception? e)
           (let ((code (os-exception-code e)))
             (and (fixnum? code)
                  (equal? (err-code->string code) +enotdir-message+))))))

(def (try-file-info (path : :string))
  (with-catch
   (lambda (e)
     (if (file-not-found-error? e)
       #f
       (raise e)))
   (lambda ()
     (file-info path))))

(def (stream-file! (path : :string) (req : Request) (res : ResponseHandler))
  => :void
  (let ((reader
         (with-catch
          (lambda (e) (if (file-not-found-error? e) #f (raise e)))
          (lambda () (open-file-reader path)))))
    (if reader
      (using (reader reader : Reader)
        (unwind-protect
          (using (writer (res.begin! OK [(content-type path)]) : Writer)
            (unwind-protect
              (let (buffer (buffer-cache.get default-buffer-size))
                (unwind-protect
                  (io-copy! reader writer buffer)
                  (buffer-cache.put! buffer)))
              (ignore-errors (writer.close))))
          (ignore-errors (reader.close))))
      (using (handler Not-Found-handler : RequestHandler)
        (handler.handle-request! req res))))
  #!void)

(def (try-read-file-u8vector (path : :string))
  (with-catch
   (lambda (e) (if (no-such-file-or-directory-exception? e) #f (raise e)))
   (lambda () (read-file-u8vector path))))

;; TODO handle ranges
(implement RequestHandler
  (file-handler
   (handle-request!
    (lambda (self req res)
      (let (info (try-file-info self.path))
        (if info
          (cond
           ((not (eq? (file-info-type info) 'regular))
            (using (handler Forbidden-handler : RequestHandler)
              (handler.handle-request! req res)))
           ((> (file-info-size info) cache-threshold)
            (stream-file! self.path req res))
           (else
            (let (content (try-read-file-u8vector self.path))
              (if content
                (res.write! OK [(content-type self.path)] (:- content :u8vector))
                (using (handler Not-Found-handler : RequestHandler)
                  (handler.handle-request! req res))))))
          (using (handler Not-Found-handler : RequestHandler)
            (handler.handle-request! req res)))))))
  (caching-file-handler
   (handle-request!
    (lambda (self req res)
      (let (info (try-file-info self.path))
        (if info
          (cond
           ((not (eq? (file-info-type info) 'regular))
            (using (handler Forbidden-handler : RequestHandler)
              (handler.handle-request! req res)))
           ((> (file-info-size info) cache-threshold)
            ;; don't cache
            (do-with-lock self.mx
              (set! self.cache #f)
              (set! self.ts #f))
            (stream-file! self.path req res))
           (else
            (let ((mtime (time->seconds (file-info-last-modification-time info)))
                  (cached #f)
                  (cached-ts #f))
              (do-with-lock self.mx
                (set! cached self.cache)
                (set! cached-ts self.ts))
              (if (and cached cached-ts (< mtime cached-ts))
                (res.write! OK [(content-type self.path)] (:- cached :u8vector))
                (let* ((now (##current-time-point))
                       (content (try-read-file-u8vector self.path)))
                  (if content
                    (let ((bytes (:- content :u8vector)))
                      (do-with-lock self.mx
                        (if (fx<= (u8vector-length bytes) cache-threshold)
                          (begin
                            (set! self.cache bytes)
                            (set! self.ts now))
                          (begin
                            (set! self.cache #f)
                            (set! self.ts #f))))
                      (res.write! OK [(content-type self.path)] bytes))
                    (begin
                      (do-with-lock self.mx
                        (set! self.cache #f)
                        (set! self.ts #f))
                      (using (handler Not-Found-handler : RequestHandler)
                        (handler.handle-request! req res)))))))))
          (begin
            (do-with-lock self.mx
              (set! self.cache #f)
              (set! self.ts #f))
            (using (handler Not-Found-handler : RequestHandler)
              (handler.handle-request! req res)))))))))
