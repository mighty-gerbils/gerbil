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

(defstruct cached-contents
  ((content :- :u8vector)
   (info    :- :file-info))
  final: #t)

(defstruct copy-listing
  ((codings :- (AList :string :string))
   (info    :- :file-info)
   (time    :- :real))
  final: #t)

(defstruct (caching-file-handler file-handler)
  ((cache   :- (Maybe cached-contents))
   (listing :- (Maybe copy-listing))))

(def (new-file-handler (path : :string))
  => RequestHandler
  (RequestHandler
   (make-file-handler path (file-headers path))))

(def (new-caching-file-handler (path : :string))
  => RequestHandler
  (RequestHandler
   (make-caching-file-handler path (file-headers path) #f #f)))

(def (file-headers (path : :string))
  => (AList :string :string)
  [(cons "Content-Type" (mime-file-type path))])

;; A deployment can replace a file with an older one, even across devices
;; when a symlink points at a different release.
(def (same-file-version? (a : :file-info) (b : :file-info))
  => :boolean
  (and (eqv? (file-info-device a) (file-info-device b))
       (eqv? (file-info-inode a) (file-info-inode b))
       (= (file-info-size a) (file-info-size b))
       (= (time->seconds (file-info-last-modification-time a))
          (time->seconds (file-info-last-modification-time b)))))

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

;; The copies of the file at path among codings, entries of
;; precompressed-codings, that are regular files, in their order: lists of the
;; coding, the path of the copy and its file info.
(def (present-copies (path    : :string)
                     (codings : (AList :string :string)))
  => (List :list)
  (filter-map
   (lambda (entry)
     (let* ((copy (string-append path (cdr entry)))
            (copy-info (file-info-if-present copy)))
       (and copy-info
            (eq? (file-info-type copy-info) 'regular)
            [(car entry) copy copy-info])))
   codings))

;; The copies not older than the file that info describes; an older copy is
;; stale and is left out.
(def (fresh-copies (copies : (List :list)) info)
  => (List :list)
  (let (mtime (time->seconds (file-info-last-modification-time info)))
    (filter (lambda (copy)
              (>= (time->seconds (file-info-last-modification-time (caddr copy)))
                  mtime))
            copies)))

;; How long, in seconds, a caching file handler goes by the copies it found
;; beside its file before it looks for all of them again.
(def copies-refresh-interval 1.0)

(def (cached-fresh-copies (self : caching-file-handler) (info : :file-info))
  => (List :list)
  ;; Recheck known copies on every request. Probe missing copies only
  ;; when the original changes or the listing expires.
  (let ((listing self.listing)
        (now (##current-time-point)))
    (if (and listing
             (< (- now listing.time) copies-refresh-interval)
             (same-file-version? info listing.info))
      (fresh-copies (present-copies self.path listing.codings) info)
      (let (present (present-copies self.path precompressed-codings))
        (set! self.listing
          (copy-listing
           (filter (lambda (entry) (assoc (car entry) present)) precompressed-codings)
           info now))
        (fresh-copies present info)))))

;; The precompressed copy to send, among the fresh copies, as the path of the
;; copy, its coding and its file info, or #f for the file itself; the coding is
;; negotiated with the request's Accept-Encoding fields as the server
;; negotiates compression. The last value is true when there is any fresh
;; copy, so that the response varies with Accept-Encoding.
(def (precompressed-variant (copies : (List :list)) (req : Request))
  (let (coding (and (pair? copies)
                   (negotiate-content-coding
                    (request-accept-encoding (Request-headers req))
                    (map car copies))))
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

;; Send a precompressed copy of the file, among its fresh copies, when there is
;; one the request accepts, and return #t; otherwise return #f, with the headers for the file itself.
(def (send-precompressed! (res     : ResponseHandler)
                          (req     : Request)
                          (copies  : (List :list))
                          (headers : (AList :string :string)))
  (let ((values copy coding copy-info any?) (precompressed-variant copies req))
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
                (send-precompressed!
                 res req
                 (fresh-copies (present-copies self.path precompressed-codings) info)
                 self.headers))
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
                (send-precompressed! res req (cached-fresh-copies self info) self.headers))
            (cond
             (sent? (void))
             ((> (file-info-size info) cache-threshold)
              ;; don't cache
              (when self.cache
                (set! self.cache #f))
              (send-file! res self.path info headers))
             (else
              (let (cached self.cache)
                (if (and cached (same-file-version? cached.info info))
                  (res.write! OK headers cached.content)
                  ;; A deployment may replace the file while we read it.
                  ;; Cache the bytes only if both observations agree.
                  (let* ((content (read-file-u8vector self.path))
                         (after (file-info-if-present self.path)))
                    (set! self.cache
                      (and after
                           (= (u8vector-length content) (file-info-size info))
                           (same-file-version? info after)
                           (cached-contents content info)))
                    (res.write! OK headers content))))))))))))))
