# HTTP client

## Overview

Issue a request to a URL string or a [`URL`](../url.md) object. The
returned `Request` gives access to the response status, headers and body
reader. The [HTTP overview](../http.md) runs both ends locally.

Check the status before choosing how to handle the body. `Request-content`
reads the remaining bytes and closes the request. If you only need the
headers, call `Request-close` once you have them.

```scheme
(import :std/net/http/client)
```

### Request headers

The client sends `Host`, `User-Agent`, `Connection: close`, `Accept` and
`Accept-Encoding`, and `Content-Length` when there is a body. A `Host`,
`User-Agent`, `Connection`, `Accept` or `Accept-Encoding` in `headers:` replaces the client's
own, whatever the case of its name. Other headers are added as they are given.

### Reading or discarding a response

```scheme
(def (fetch target)
  (let (req (http-get target follow-redirects: #f) : Request)
    (if (= req.status 200)
      (Request-content req)
      (begin (Request-close req) #f))))
```

`Request-content` consumes the remaining body and closes the request,
including on failure. For streaming access, consume `req.reader` inside
a `try` with `(finally (Request-close req))`. HTTP error statuses are
available in `req.status`, so the caller can decide whether to read
the response body.

### Redirects

The convenience procedures follow 301, 302, 303, 307 and 308 by default,
reissuing the same method, headers and body. After a 303 the new request
is a `GET`, or a `HEAD` if it was one, without the body and the headers
that describe it. Disable automatic following
when the application needs to inspect a destination before forwarding
the request. A missing location, the same method and URL again or exhaustion of the
redirect limit raises an I/O error.

`Authorization`, `Cookie`, `Host` and `Proxy-Authorization` are left out when a
redirect leads to another origin, that is another scheme, host or port,
and stay out for the rest of the chain. Other headers go along.

## Exports

| Binding | Purpose |
| --- | --- |
| [`Request`](#request), [`Request?`](#request) | Inspect a response. |
| [`defrequest-method`](#defrequest-method) | Define a method wrapper. |
| [`http-basic-auth-header`](#http-basic-auth-header) | Construct a Basic header. |
| [`http-connect`](#http-connect) | Override connection creation. |
| [`http-cookie-header`](#http-cookie-header) | Construct a Cookie header. |
| [`http-delete`](#http-delete) | Send DELETE. |
| [`http-digest-auth-header`](#http-digest-auth-header) | Reserved binding. |
| [`http-form-data-header`](#http-form-data-header) | Declare a form body. |
| [`http-get`](#http-get) | Send GET. |
| [`http-head`](#http-head) | Send HEAD. |
| [`http-options`](#http-options) | Send OPTIONS. |
| [`http-post`](#http-post) | Send POST. |
| [`http-put`](#http-put) | Send PUT. |
| [`http-request`](#http-request) | Specify a method and redirect state. |
| [`Request-close`](#request-close) | Release the connection. |
| [`Request-content`](#request-content) | Read the body and close. |

## Reference

### Types and templates

#### Request

```scheme def
(defclass Request
  ((url         :- URL)
   (method      :- :string)
   (history     :- (List URL))
   (status      :- :fixnum)
   (status-line :- :string)
   (headers     :- (AList :string :string))
   (sock        :- StreamSocket)
   (reader      :- BufferedReader)
   (writer      :- BufferedWriter))
  final: #t
  transparent: #f
  print: (url method status))
```

Use `Request-status` for the numeric status and `Request-status-line` for its line. Other fields are `url`, `method`, `history`, `headers`, `sock`, `reader` and `writer`. The client and [server](server.md) each define their own `Request` type.

### Macros

#### defrequest-method

```scheme def
(defrequest-method name "METHOD")
```

Generate a procedure accepting the same keywords as `http-get` and supplying the designated method string.

### Procedures

#### http-basic-auth-header

```scheme def
(def (http-basic-auth-header (user     : :string)
                             (password : :string))
  => (Pair :string :string))
```

Return an Authorization pair containing the encoded username and password.

#### http-connect

```scheme def
(def http-connect (make-parameter #f))
```

Parameter initially `#f`. A replacement procedure receives the resolved endpoint and must return a `StreamSocket`. Bind it dynamically with `parameterize`.

#### http-cookie-header

```scheme def
(def (http-cookie-header (cookies : (AList :string :t)))
  => (Pair :string :string))
```

Convert each value with `to-string` and join the pairs in order.

#### http-delete

```scheme def
(def (http-delete target
               headers:          (headers       :^ (AList :string :string) := [])
               body:             (body          : :u8vector := '#u8())
               follow-redirects: (follow?       : :boolean := #t)
               max-redirects:    (max-redirects : :fixnum := 10)
               ssl-context:      (ssl-ctx       :~ SSL_CTX? :- :foreign := (default-client-ssl-context)))
  => Request)
```

Issue a `DELETE` request. Header names and values are strings. The optional body is a byte vector. Read or close the returned request.

#### http-digest-auth-header

```scheme def
(def (http-digest-auth-header . args)
  => :pair)
```

This procedure is currently unimplemented.

#### http-form-data-header

```scheme def
(def (http-form-data-header)
  => (:- (Pair :string :string)))
```

Return the Content-Type pair for a URL-encoded form. Encode the body separately.

#### http-get

```scheme def
(def (http-get target
               headers:          (headers       :^ (AList :string :string) := [])
               body:             (body          : :u8vector := '#u8())
               follow-redirects: (follow?       : :boolean := #t)
               max-redirects:    (max-redirects : :fixnum := 10)
               ssl-context:      (ssl-ctx       :~ SSL_CTX? :- :foreign := (default-client-ssl-context)))
  => Request)
```

Issue a `GET` request. Header names and values are strings. The optional body is a byte vector. Read or close the returned request.

#### http-head

```scheme def
(def (http-head target
               headers:          (headers       :^ (AList :string :string) := [])
               body:             (body          : :u8vector := '#u8())
               follow-redirects: (follow?       : :boolean := #t)
               max-redirects:    (max-redirects : :fixnum := 10)
               ssl-context:      (ssl-ctx       :~ SSL_CTX? :- :foreign := (default-client-ssl-context)))
  => Request)
```

Issue a `HEAD` request. Header names and values are strings. The optional body is a byte vector. Close the request after inspecting the headers.

#### http-options

```scheme def
(def (http-options target
               headers:          (headers       :^ (AList :string :string) := [])
               body:             (body          : :u8vector := '#u8())
               follow-redirects: (follow?       : :boolean := #t)
               max-redirects:    (max-redirects : :fixnum := 10)
               ssl-context:      (ssl-ctx       :~ SSL_CTX? :- :foreign := (default-client-ssl-context)))
  => Request)
```

Issue a `OPTIONS` request. Header names and values are strings. The optional body is a byte vector. Read or close the returned request.

#### http-post

```scheme def
(def (http-post target
               headers:          (headers       :^ (AList :string :string) := [])
               body:             (body          : :u8vector := '#u8())
               follow-redirects: (follow?       : :boolean := #t)
               max-redirects:    (max-redirects : :fixnum := 10)
               ssl-context:      (ssl-ctx       :~ SSL_CTX? :- :foreign := (default-client-ssl-context)))
  => Request)
```

Issue a `POST` request. Header names and values are strings. The optional body is a byte vector. Read or close the returned request.

#### http-put

```scheme def
(def (http-put target
               headers:          (headers       :^ (AList :string :string) := [])
               body:             (body          : :u8vector := '#u8())
               follow-redirects: (follow?       : :boolean := #t)
               max-redirects:    (max-redirects : :fixnum := 10)
               ssl-context:      (ssl-ctx       :~ SSL_CTX? :- :foreign := (default-client-ssl-context)))
  => Request)
```

Issue a `PUT` request. Header names and values are strings. The optional body is a byte vector. Read or close the returned request.

#### http-request

```scheme def
(def (http-request (url : URL)
                   method:           (method        : :string)
                   headers:          (user-headers  : (AList :string :string))
                   body:             (body          : :u8vector := '#u8())
                   follow-redirects: (follow?       : :boolean)
                   redirect-history: (history       : (List URL))
                   max-redirects:    (max-redirects : :fixnum)
                   ssl-context:      (ssl-ctx       :~ SSL_CTX? :- :foreign))
  => Request)
```

This is the common entry point for the method wrappers. Pass a parsed URL and start with an empty redirect history.

#### Request-close

```scheme def
(def (Request-close (req : Request))
  => :void)
```

Attempt to close the buffered reader, writer and socket. Ignore errors while closing.

#### Request-content

```scheme def
(def (Request-content (req : Request))
  => :u8vector)
```

Return all remaining bytes in one vector. The reader accounts for framing and, in builds with zlib, supported response compression.
