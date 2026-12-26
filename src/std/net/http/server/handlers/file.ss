;;; -*- Gerbil -*-
;;; © vyzo
;;; file handlers
(import :std/error
        :std/interface
        :std/io
        :std/io/bio/cache
        :std/net/mime/file
        ../encoding
        ../interface
        ../status
        ./empty)
(export new-file-handler
        new-caching-file-handler)

(def cache-threshold 32768)

(defstruct file-handler
  ((path    :- :string)
   (headers :- (AList :string :string))))

(defstruct (caching-file-handler file-handler)
  ((cache :- (Maybe :u8vector))
   (ts    :- :flonum)))

(def (new-file-handler (path : :string))
  => RequestHandler
  (RequestHandler
   (make-file-handler path (file-headers path))))

(def (new-caching-file-handler (path : :string))
  => RequestHandler
  (RequestHandler
   (make-caching-file-handler path (file-headers path) #f 0.0)))

(def (file-headers (path : :string))
  => (AList :string :string)
  [(cons "Content-Type" (mime-file-type path))])

(def (file-info-if-present (path : :string))
  (try
   (file-info path)
   (catch (no-such-file-or-directory-exception? _) #f)
   (catch (permission-denied-exception? _) #f)
   (catch (os-exception? _) #f)))

;; Precompressed copies of a file, in the server's order of preference: a
;; request for app.js that accepts brotli gets app.js.br when it exists and is
;; not older than app.js. The coding names are those of Accept-Encoding.
(def precompressed-codings
  [["br" . ".br"] ["zstd" . ".zst"] ["gzip" . ".gz"]])

;; The fresh copies of the file at path, in the order of precompressed-codings,
;; as lists of the coding, the path of the copy and its file info. A copy older
;; than the file is stale and is left out.
(def (fresh-copies (path : :string) info)
  => (List :list)
  (let (mtime (time->seconds (file-info-last-modification-time info)))
    (filter-map
     (lambda (entry)
       (let* ((copy (string-append path (cdr entry)))
              (copy-info (file-info-if-present copy)))
         (and copy-info
              (eq? (file-info-type copy-info) 'regular)
              (>= (time->seconds (file-info-last-modification-time copy-info))
                  mtime)
              [(car entry) copy copy-info])))
     precompressed-codings)))

;; The precompressed copy to send for path, as the path of the copy, its coding
;; and its file info, or #f for the file itself; the coding is negotiated with
;; the request's Accept-Encoding fields as the server negotiates compression.
;; The last value is true when the file has any fresh copy, so that the
;; response varies with Accept-Encoding.
(def (precompressed-variant (path : :string) info (req : Request))
  (let* ((copies (fresh-copies path info))
         (coding (and (pair? copies)
                      (negotiate-content-coding
                       (request-accept-encoding (Request-headers req))
                       (map car copies)))))
    (match (and coding (assoc coding copies))
      ([coding copy copy-info]
       (values copy coding copy-info #t))
      (else
       (values #f #f #f (pair? copies))))))

;; Send the file at path, streamed when it is large.
(def (send-file! (res : ResponseHandler) (path : :string) info
                 (headers : (AList :string :string)))
  (if (> (file-info-size info) cache-threshold)
    (using ((reader (open-file-reader path)
                    : Reader)
            (writer (res.begin! OK headers)
                    : Writer))
      (let (buffer (buffer-cache.get default-buffer-size))
        (unwind-protect!
          (io-copy! reader writer buffer)
          (buffer-cache.put! buffer)
          (reader.close)
          (writer.close))))
    (res.write! OK headers (read-file-u8vector path))))

;; Send a precompressed copy of the file when there is one the request accepts,
;; and return #t; otherwise return #f, with the headers for the file itself.
(def (send-precompressed! (res : ResponseHandler) (req : Request) (path : :string) info
                          (headers : (AList :string :string)))
  (let ((values copy coding copy-info any?) (precompressed-variant path info req))
    (cond
     (copy
      (send-file! res copy copy-info
                  (cons* (cons "Content-Encoding" coding)
                         (cons "Vary" "Accept-Encoding")
                         headers))
      (values #t headers))
     (any?
      (values #f (cons (cons "Vary" "Accept-Encoding") headers)))
     (else
      (values #f headers)))))

;; TODO handle ranges
(implement RequestHandler
  (file-handler
   (handle-request!
    (lambda (self req res)
      (let (info (file-info-if-present self.path))
        (cond
         ((not info)
          (using (handler Not-Found-handler : RequestHandler)
            (handler.handle-request! req res)))
         ((not (eq? (file-info-type info) 'regular))
          (using (handler Forbidden-handler : RequestHandler)
            (handler.handle-request! req res)))
         (else
          (let ((values sent? headers)
                (send-precompressed! res req self.path info self.headers))
            (unless sent?
              (send-file! res self.path info headers)))))))))
  (caching-file-handler
   (handle-request!
    (lambda (self req res)
      (let (info (file-info-if-present self.path))
        (cond
         ((not info)
          (using (handler Not-Found-handler : RequestHandler)
            (handler.handle-request! req res)))
         ((not (eq? (file-info-type info) 'regular))
          (using (handler Forbidden-handler : RequestHandler)
            (handler.handle-request! req res)))
         (else
          (let ((values sent? headers)
                (send-precompressed! res req self.path info self.headers))
            (cond
             (sent? (void))
             ((> (file-info-size info) cache-threshold)
              ;; don't cache
              (when self.cache
                (set! self.cache #f))
              (send-file! res self.path info headers))
             ((and self.cache
                   (< (time->seconds (file-info-last-modification-time info))
                      self.ts))
              (res.write! OK headers self.cache))
             (else
              (let (content (read-file-u8vector self.path))
                (set! self.cache content)
                (set! self.ts (##current-time-point))
                (res.write! OK headers content))))))))))))
