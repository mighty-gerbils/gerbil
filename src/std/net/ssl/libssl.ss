;;; -*- Gerbil -*-
;;; © vyzo
;;; libssl FFI
(import (only-in :std/error raise-io-error))

(def SSL_ERROR_WANT_READ  #\r)
(def SSL_ERROR_WANT_WRITE #\w)

(def (make-client-ssl-context (min-protocol-version TLS1_2_VERSION))
  (make-client-ssl-context/v min-protocol-version))

(def (make-server-ssl-context cert-path key-path
                              (min-protocol-version TLS1_2_VERSION))
  (for-each (lambda (path)
              (unless (file-exists? path)
                (raise-io-error make-server-ssl-context "no such file" path)))
            [cert-path key-path])
  (or (make-server-ssl-context/v cert-path key-path min-protocol-version)
      (raise-io-error make-server-ssl-context
                      "cannot load the certificate and its key" cert-path key-path)))

;; A handshake that asks for `name` (SNI) goes on with the certificate and
;; chain of the context `named` instead of `ctx`'s. A name is exact
;; ("www.example.com", any case) or a wildcard for one label more
;; ("*.example.com"); an exact name wins, and a name not listed keeps `ctx`.
;; The connection keeps the policy of `ctx`, its protocol versions and its
;; verification of clients, so `named` must have the same: one that differs
;; is refused. Add the names before `ctx` serves connections.
(def (ssl-context-add-server-name! (ctx :~ SSL_CTX?) name (named :~ SSL_CTX?))
  (let (r (ssl-context-add-server-name/c ctx name named))
    (unless (eqv? r 1)
      (error (case r
               ((-2) "a TLS context cannot answer a server name with itself")
               ((-6) "the named TLS context verifies peers otherwise than the listener's")
               ((-7) "the named TLS context allows other protocol versions than the listener's")
               (else "cannot add the server name to the TLS context"))
             name r))))

;; The DNS names on the certificate of `ctx`, all of them: its subjectAltName,
;; else its common name; [] without a certificate.
(def (ssl-context-certificate-names (ctx :~ SSL_CTX?))
  (let (count (ssl-context-dns-name-count/c ctx))
    (cond
     ((fx< count 0) [])
     ((fxzero? count)
      (let (name (ssl-context-common-name/c ctx))
        (if name [name] [])))
     (else
      (let loop ((i (fx1- count)) (names []))
        (if (fx< i 0)
          names
          (let (name (ssl-context-dns-name/c ctx i))
            (unless name
              (error "a DNS name of the certificate cannot be read" i))
            (loop (fx1- i) (cons name names)))))))))

(cond-expand
  (,(compilation-target? C)
(export (except-out #t EVP_PKEY? def-ssl-call
                    ssl-context-add-server-name/c ssl-context-dns-name-count/c
                    ssl-context-dns-name/c ssl-context-common-name/c
                    __ssl-connect __ssl-accept __ssl-read __ssl-write
                    __ssl-shutdown __ssl-set-host __ssl-set-fd))
(import :std/ffi
        (runtime: :std/crypto/libcrypto))

(C-ffi-macrology)
(C-include "<arpa/inet.h>"
           "<errno.h>"
           "<openssl/ssl.h>"
           "<openssl/conf.h>"
           "<openssl/err.h>"
           "<openssl/bio.h>"
           "<openssl/x509v3.h>")

;; SYSCALL covers this machine's failures as well as the peer's, so it is not
;; classified as a retryable peer failure. statem.c appends
;; INTERNAL_ERROR after buffer allocation failures. ERR_GET_REASON retains the
;; common/fatal flags present in these constants; do not strip flags on one side
;; or classify every fatal protocol error as local. Leave the error queue intact.
(def-C-lambda (SSL_error_is_local (code : int) (last : unsigned-long))
  => bool
  "___return(___arg1 == SSL_ERROR_SYSCALL ||
             ERR_GET_REASON(___arg2) == ERR_R_MALLOC_FAILURE ||
             ERR_GET_REASON(___arg2) == ERR_R_INTERNAL_ERROR);")

(C-declare #<<END-C
static int ffi_sk_GENERAL_NAME_num(const STACK_OF(GENERAL_NAME) *sk)
{
  return OPENSSL_sk_num((const OPENSSL_STACK *)sk);
}

static GENERAL_NAME *ffi_sk_GENERAL_NAME_value(const STACK_OF(GENERAL_NAME) *sk, int idx)
{
  return (GENERAL_NAME *)OPENSSL_sk_value((const OPENSSL_STACK *)sk, idx);
}

static ___SCMOBJ ffi_release_SSL_CTX (void *ptr)
{
 SSL_CTX_free((SSL_CTX*) ptr);
 return ___FIX (___NO_ERR);
}

static ___SCMOBJ ffi_release_SSL (void *ptr)
{
 SSL_free((SSL*) ptr);
 return ___FIX (___NO_ERR);
}

static ___SCMOBJ ffi_release_X509 (void *ptr)
{
 X509_free((X509*) ptr);
 return ___FIX (___NO_ERR);
}

static ___SCMOBJ ffi_ssl_error(SSL *ssl, int r, ___SCMOBJ detail)
{
 int sys = errno;
 int err = SSL_get_error(ssl, r);
 unsigned long last = ERR_peek_last_error();
 /* OpenSSL 3.0 leaves a failed system call in errno alone; later versions also
  * queue it, in this form. */
 if (err == SSL_ERROR_SYSCALL && last == 0 && sys != 0) {
  last = (unsigned long)ERR_SYSTEM_FLAG | (unsigned long)sys;
 }
 switch (err) {
  case SSL_ERROR_WANT_READ:
   return ___CHR(114);
  case SSL_ERROR_WANT_WRITE:
   return ___CHR(119);
  case SSL_ERROR_ZERO_RETURN:
   return ___FIX(0);
  default: {
   ___S64 *fields = ___CAST(___S64*, ___BODY_AS(detail, ___tS64VECTOR));
   fields[0] = r;
   fields[1] = err;
   fields[2] = last;
   return ___FAL;
  }
 }
}

/* Scheme threads share the OS thread's error queue and errno. Clear them before
 * each I/O operation, keeping the operation and its error capture in the same C
 * call. */
static void ffi_ssl_clear_errors(void)
{
 ERR_clear_error();
 errno = 0;
}

static ___SCMOBJ ffi_ssl_connect(SSL *ssl, ___SCMOBJ detail)
{
 ffi_ssl_clear_errors();
 int r = SSL_connect(ssl);
 if (r > 0) {
  return ___FIX(r);
 }

 return ffi_ssl_error(ssl, r, detail);
}

static ___SCMOBJ ffi_ssl_accept(SSL *ssl, ___SCMOBJ detail)
{
 ffi_ssl_clear_errors();
 int r = SSL_accept(ssl);
 if (r > 0) {
  return ___FIX(r);
 }

 return ffi_ssl_error(ssl, r, detail);
}

static ___SCMOBJ ffi_ssl_read(SSL *ssl, ___SCMOBJ buf, int start, int end, ___SCMOBJ detail)
{
 ffi_ssl_clear_errors();
 int r = SSL_read(ssl, U8_DATA (buf) + start, end - start);
 if (r > 0) {
  return ___FIX(r);
 }

 return ffi_ssl_error(ssl, r, detail);
}

/* The collector can move the buffer of a write while the write waits for the socket.
   By default OpenSSL refuses to go on with another address.
   The bytes and their number still have to stay the same until the write is complete,
   and no other write may start before that. */
static SSL *ffi_ssl_new(SSL_CTX *ctx)
{
 SSL *ssl = SSL_new(ctx);
 if (ssl) {
  SSL_set_mode(ssl, SSL_MODE_ACCEPT_MOVING_WRITE_BUFFER);
 }
 return ssl;
}

static ___SCMOBJ ffi_ssl_write(SSL *ssl, ___SCMOBJ buf, int start, int end, ___SCMOBJ detail)
{
 ffi_ssl_clear_errors();
 int r = SSL_write(ssl, U8_DATA (buf) + start, end - start);
 if (r > 0) {
  return ___FIX(r);
 }

 return ffi_ssl_error(ssl, r, detail);
}

static ___SCMOBJ ffi_ssl_shutdown(SSL *ssl, ___SCMOBJ detail)
{
 ffi_ssl_clear_errors();
 int r = SSL_shutdown(ssl);
 if (r > 0) {
  return ___FIX(r);
 }

 return ffi_ssl_error(ssl, r, detail);
}

static ___SCMOBJ ffi_ssl_set_host(SSL *ssl, char* hostname, ___SCMOBJ detail)
{
 unsigned char ip[sizeof(struct in6_addr)];
 size_t iplen = 0;
 if (hostname && inet_pton(AF_INET, hostname, ip) == 1) {
  iplen = sizeof(struct in_addr);
 } else if (hostname && inet_pton(AF_INET6, hostname, ip) == 1) {
  iplen = sizeof(struct in6_addr);
 }

 /* Replace both reference identifiers. Only DNS names are sent as SNI. */
 const char *dns = iplen ? NULL : hostname;
 X509_VERIFY_PARAM *param = SSL_get0_param(ssl);
 int r = X509_VERIFY_PARAM_set1_ip(param, iplen ? ip : NULL, iplen)
      && X509_VERIFY_PARAM_set1_host(param, dns, 0)
      && SSL_set_tlsext_host_name(ssl, dns);
 if (r <= 0) {
  return ffi_ssl_error(ssl, r, detail);
 }

 return ___FIX(r);
}

static ___SCMOBJ ffi_ssl_set_fd(SSL *ssl, int fd, ___SCMOBJ detail)
{
 int r = SSL_set_fd(ssl, fd);
 if (r > 0) {
  return ___FIX(r);
 }

 return ffi_ssl_error(ssl, r, detail);
 }

static SSL_CTX *ffi_client_ssl_ctx(int min_protocol_version)
{
 SSL_CTX *ctx = SSL_CTX_new(TLS_client_method());
 if (!ctx) {
  return NULL;
 }

 int r = SSL_CTX_set_min_proto_version(ctx, min_protocol_version);
 if (r <= 0) {
   ERR_print_errors_fp(stderr);
   SSL_CTX_free(ctx);
   return NULL;
 }

 SSL_CTX_set_default_verify_paths(ctx);
 SSL_CTX_set_verify(ctx, SSL_VERIFY_PEER, NULL);
 return ctx;
}

static int ffi_ssl_verify_insecure(int preverify, X509_STORE_CTX *ctx)
{
 return 1;
}

static SSL_CTX *ffi_insecure_ssl_ctx()
{
 SSL_CTX *ctx = SSL_CTX_new(TLS_method());
 if (!ctx) {
  return NULL;
 }

 SSL_CTX_set_verify(ctx, SSL_VERIFY_NONE, ffi_ssl_verify_insecure);
 return ctx;
}

static SSL_CTX *ffi_server_ssl_ctx(const char *cert_path, const char *privk_path, int min_protocol_version)
{
 SSL_CTX *ctx = SSL_CTX_new(TLS_server_method());
 if (!ctx) {
  return NULL;
 }

 int r = SSL_CTX_set_min_proto_version(ctx, min_protocol_version);
  if (r <= 0) {
   ERR_print_errors_fp(stderr);
   SSL_CTX_free(ctx);
   return NULL;
 }


 /* the certificate and the intermediates after it: a client that trusts
    only the root needs them */
 r = SSL_CTX_use_certificate_chain_file(ctx, cert_path);
 if (r <= 0) {
  SSL_CTX_free(ctx);
  ERR_print_errors_fp(stderr);
  return NULL;
  }

 r = SSL_CTX_use_PrivateKey_file(ctx, privk_path, SSL_FILETYPE_PEM);
 if (r <= 0) {
  ERR_print_errors_fp(stderr);
  SSL_CTX_free(ctx);
  return NULL;
  }

 SSL_CTX_set_verify(ctx, SSL_VERIFY_NONE, NULL);
 return ctx;
}

/* Server names (SNI): a server context keeps the names it answers for, each
   with a context of its own, and a handshake asking for one of them goes on
   with that context's certificate and chain. The connection keeps the
   listener's own policy (its protocol versions and its verification of
   clients: OpenSSL does not take them from the new context), so a named
   context must have the same, and one that differs is refused. The table
   lives in C, on the default context, so that a handshake never calls back
   into Scheme; it holds a reference to each context and is freed with the
   default context. It is not locked: names are added before the context
   serves connections. */
struct ffi_sni_entry {
 char *name;
 SSL_CTX *ctx;
 struct ffi_sni_entry *next;
};
static int ffi_sni_index = -1;

static void ffi_sni_free(void *parent, void *ptr, CRYPTO_EX_DATA *ad, int idx, long argl, void *argp)
{
 struct ffi_sni_entry *entry = ptr;
 while (entry) {
  struct ffi_sni_entry *next = entry->next;
  free(entry->name);
  SSL_CTX_free(entry->ctx);
  free(entry);
  entry = next;
 }
}

/* "*.example.com" stands for one label more: a.example.com, not example.com
   nor a.b.example.com */
static int ffi_sni_wildcard_match(const char *pattern, const char *name)
{
 const char *dot = strchr(name, '.');
 return pattern[0] == '*' && pattern[1] == '.' && dot && dot != name
   && strcasecmp(pattern + 1, dot) == 0;
}

/* the handshake goes on with the certificate and chain of ctx; a switch that
   fails ends it, rather than answering with a certificate not chosen */
static int ffi_sni_switch(SSL *ssl, SSL_CTX *ctx, int *alert)
{
 if (SSL_set_SSL_CTX(ssl, ctx) == NULL) {
  *alert = SSL_AD_INTERNAL_ERROR;
  return SSL_TLSEXT_ERR_ALERT_FATAL;
 }
 return SSL_TLSEXT_ERR_OK;
}

static int ffi_sni_callback(SSL *ssl, int *alert, void *arg)
{
 const char *name = SSL_get_servername(ssl, TLSEXT_NAMETYPE_host_name);
 struct ffi_sni_entry *entries, *entry;
 if (!name) {
  return SSL_TLSEXT_ERR_OK;
 }
 entries = SSL_CTX_get_ex_data((SSL_CTX *)arg, ffi_sni_index);
 /* a name as it is first, then a wildcard; else the default context */
 for (entry = entries; entry; entry = entry->next) {
  if (strcasecmp(entry->name, name) == 0) {
   return ffi_sni_switch(ssl, entry->ctx, alert);
  }
 }
 for (entry = entries; entry; entry = entry->next) {
  if (ffi_sni_wildcard_match(entry->name, name)) {
   return ffi_sni_switch(ssl, entry->ctx, alert);
  }
 }
 return SSL_TLSEXT_ERR_OK;
}

static int ffi_ssl_ctx_add_server_name(SSL_CTX *ctx, const char *name, SSL_CTX *named)
{
 struct ffi_sni_entry *entry;
 /* the index of the table on a context, made on first use */
 if (ffi_sni_index < 0) {
  ffi_sni_index = SSL_CTX_get_ex_new_index(0, NULL, NULL, NULL, ffi_sni_free);
 }
 if (ffi_sni_index < 0) {
  return -1;
 }
 if (ctx == named) {
  return -2;
 }
 /* the listener's policy holds for every name */
 if (SSL_CTX_get_verify_mode(ctx) != SSL_CTX_get_verify_mode(named)) {
  return -6;
 }
 if (SSL_CTX_get_min_proto_version(ctx) != SSL_CTX_get_min_proto_version(named)
     || SSL_CTX_get_max_proto_version(ctx) != SSL_CTX_get_max_proto_version(named)) {
  return -7;
 }
 entry = malloc(sizeof *entry);
 if (!entry) {
  return -3;
 }
 entry->name = strdup(name);
 if (!entry->name || !SSL_CTX_up_ref(named)) {
  free(entry->name);
  free(entry);
  return -4;
 }
 entry->ctx = named;
 entry->next = SSL_CTX_get_ex_data(ctx, ffi_sni_index);
 if (!SSL_CTX_set_ex_data(ctx, ffi_sni_index, entry)) {
  SSL_CTX_free(named);
  free(entry->name);
  free(entry);
  return -5;
 }
 SSL_CTX_set_tlsext_servername_callback(ctx, ffi_sni_callback);
 SSL_CTX_set_tlsext_servername_arg(ctx, ctx);
 return 1;
}

__thread char openssl_x509_name_buf[16384];
static char *ffi_X509_get_common_name(X509 *cert)
{
 const X509_NAME *name = X509_get_subject_name(cert);
 int index = name ? X509_NAME_get_index_by_NID(name, NID_commonName, -1) : -1;
 if (index < 0) {
  return NULL;
 }

 const X509_NAME_ENTRY *entry = X509_NAME_get_entry(name, index);
 unsigned char *utf8 = NULL;
 int len = ASN1_STRING_to_UTF8(&utf8, X509_NAME_ENTRY_get_data(entry));
 char *result = NULL;
 if (len > 0 && (size_t)len < sizeof(openssl_x509_name_buf) && !memchr(utf8, 0, len)) {
  memcpy(openssl_x509_name_buf, utf8, len);
  openssl_x509_name_buf[len] = 0;
  result = openssl_x509_name_buf;
 }
 OPENSSL_free(utf8);
 return result;
}

static char *ffi_X509_get_san_uris(X509 *cert)
{
 size_t cursor = 0;
 GENERAL_NAMES *san_names = X509_get_ext_d2i(cert, NID_subject_alt_name, NULL, NULL);
 if (!san_names) {
  return NULL;
 }

 int count = ffi_sk_GENERAL_NAME_num(san_names);
 for (int i = 0; i < count; i++) {
  const GENERAL_NAME *name = ffi_sk_GENERAL_NAME_value(san_names, i);
  if (name->type == GEN_URI) {
   const ASN1_IA5STRING *uri = name->d.uniformResourceIdentifier;
#if OPENSSL_VERSION_NUMBER >= 0x40100000L
   size_t len = ASN1_STRING_get_length(uri);
#else
   size_t len = ASN1_STRING_length(uri);
#endif
   if (len > sizeof(openssl_x509_name_buf) - cursor - 2) {
    break;
   }
   memcpy(openssl_x509_name_buf + cursor, ASN1_STRING_get0_data(uri), len);
   cursor += len;
   openssl_x509_name_buf[cursor++] = ',';
  }
 }
 GENERAL_NAMES_free(san_names);
 if (!cursor) {
  return NULL;
 }

 openssl_x509_name_buf[cursor] = 0;
 return openssl_x509_name_buf;
}

/* The DNS names a context's certificate is for (its subjectAltName), one at
   a time, so that none is lost: their number (-1 without a certificate), and
   the one at index i, or NULL when it holds a NUL byte or is longer than the
   buffer. */
static int ffi_ssl_ctx_dns_name_count(SSL_CTX *ctx)
{
 X509 *cert = SSL_CTX_get0_certificate(ctx);
 GENERAL_NAMES *san_names;
 int dns = 0;
 if (!cert) {
  return -1;
 }
 san_names = X509_get_ext_d2i(cert, NID_subject_alt_name, NULL, NULL);
 if (!san_names) {
  return 0;
 }
 int count = ffi_sk_GENERAL_NAME_num(san_names);
 for (int i = 0; i < count; i++) {
  if (ffi_sk_GENERAL_NAME_value(san_names, i)->type == GEN_DNS) {
   dns++;
  }
 }
 GENERAL_NAMES_free(san_names);
 return dns;
}

static char *ffi_ssl_ctx_dns_name(SSL_CTX *ctx, int index)
{
 X509 *cert = SSL_CTX_get0_certificate(ctx);
 GENERAL_NAMES *san_names;
 char *result = NULL;
 int dns = 0;
 if (!cert) {
  return NULL;
 }
 san_names = X509_get_ext_d2i(cert, NID_subject_alt_name, NULL, NULL);
 if (!san_names) {
  return NULL;
 }
 int count = ffi_sk_GENERAL_NAME_num(san_names);
 for (int i = 0; i < count; i++) {
  const GENERAL_NAME *name = ffi_sk_GENERAL_NAME_value(san_names, i);
  if (name->type == GEN_DNS && dns++ == index) {
   const ASN1_IA5STRING *dnsname = name->d.dNSName;
#if OPENSSL_VERSION_NUMBER >= 0x40100000L
   size_t len = ASN1_STRING_get_length(dnsname);
#else
   size_t len = ASN1_STRING_length(dnsname);
#endif
   const unsigned char *data = ASN1_STRING_get0_data(dnsname);
   if (len < sizeof(openssl_x509_name_buf) && !memchr(data, 0, len)) {
    memcpy(openssl_x509_name_buf, data, len);
    openssl_x509_name_buf[len] = 0;
    result = openssl_x509_name_buf;
   }
   break;
  }
 }
 GENERAL_NAMES_free(san_names);
 return result;
}

/* the common name of a context's certificate, or NULL without one */
static char *ffi_ssl_ctx_common_name(SSL_CTX *ctx)
{
 X509 *cert = SSL_CTX_get0_certificate(ctx);
 return cert ? ffi_X509_get_common_name(cert) : NULL;
}

static X509 *ffi_X509_read(const char *path)
{
 BIO *bp = BIO_new(BIO_s_file());
 if (!bp) {
  return NULL;
 }

 int r = BIO_read_filename(bp, path);
 if (r <= 0) {
  ERR_print_errors_fp(stderr);
  BIO_free(bp);
  return NULL;
 }

 X509 *x509 = PEM_read_bio_X509(bp, NULL, 0, NULL);
 if (!x509) {
  ERR_print_errors_fp(stderr);
  BIO_free(bp);
  return NULL;
 }

 BIO_free(bp);
 return x509;
}

static SSL_CTX *ffi_mutual_tls_ctx(const char *caroot, const char *ca_file, const char *ca_path, const char *cert_chain_path, const char *privk_path)
{
 int r;

 SSL_CTX *ctx = SSL_CTX_new(TLS_method());
 if (!ctx) {
  return NULL;
 }

 r = SSL_CTX_set_min_proto_version(ctx, TLS1_2_VERSION);
 if (r <= 0) {
  ERR_print_errors_fp(stderr);
  SSL_CTX_free(ctx);
  return NULL;
 }

 // Install the root before verification. Never retry X509_verify_cert on
 // an active store context: its negative error code can count as success
 // when returned from a verification callback.
 if (caroot) {
  X509 *caroot_cert = ffi_X509_read(caroot);
  if (!caroot_cert) {
   SSL_CTX_free(ctx);
   return NULL;
  }

  r = X509_STORE_add_cert(SSL_CTX_get_cert_store(ctx), caroot_cert);
  X509_free(caroot_cert);
  if (r <= 0) {
   ERR_print_errors_fp(stderr);
   SSL_CTX_free(ctx);
   return NULL;
  }
 }

 r = SSL_CTX_set_session_id_context(ctx, "gerbil", 6);
 if (r <= 0) {
  ERR_print_errors_fp(stderr);
  SSL_CTX_free(ctx);
  return NULL;
 }

 r = SSL_CTX_use_certificate_chain_file(ctx, cert_chain_path);
 if (r <= 0) {
  ERR_print_errors_fp(stderr);
  SSL_CTX_free(ctx);
  return NULL;
 }

 r = SSL_CTX_use_PrivateKey_file(ctx, privk_path, SSL_FILETYPE_PEM);
 if (r <= 0) {
  ERR_print_errors_fp(stderr);
  SSL_CTX_free(ctx);
  return NULL;
 }

 r = SSL_CTX_load_verify_locations(ctx, ca_file, ca_path);
 if (r <= 0) {
  ERR_print_errors_fp(stderr);
  SSL_CTX_free(ctx);
  return NULL;
 }

 r = SSL_CTX_build_cert_chain(ctx, SSL_BUILD_CHAIN_FLAG_CHECK);
 if (r <= 0) {
  ERR_print_errors_fp(stderr);
  SSL_CTX_free(ctx);
  return NULL;
 }

 SSL_CTX_set_client_CA_list(ctx, SSL_load_client_CA_file(ca_file));
 SSL_CTX_set_verify(ctx, SSL_VERIFY_PEER | SSL_VERIFY_FAIL_IF_NO_PEER_CERT, NULL);
 return ctx;
}

static int ffi_ssl_verify_self_signed(int preverify, X509_STORE_CTX *ctx)
{
 if (preverify) {
  return 1;
 }

 X509 *cert = X509_STORE_CTX_get_current_cert(ctx);

 int err = X509_STORE_CTX_get_error(ctx);
 int depth = X509_STORE_CTX_get_error_depth(ctx);
 if (err == X509_V_ERR_DEPTH_ZERO_SELF_SIGNED_CERT && depth == 0) {
  if (X509_self_signed(cert, 1) == 1) {
   X509_STORE_CTX_set_error(ctx, X509_V_OK);
   return 1;
  }
 }

 return 0;
}

static SSL_CTX *ffi_self_signed_tls_ctx(EVP_PKEY *pkey, char *hostname)
{
 int r;
 X509 *x509 = NULL;
 X509_NAME *name = NULL;
 GENERAL_NAMES *names = NULL;
 GENERAL_NAME *dns = NULL;

 SSL_CTX *ctx = SSL_CTX_new(TLS_method());
 if (!ctx) {
  return NULL;
 }

 r = SSL_CTX_use_PrivateKey(ctx, pkey);
 if (r <= 0) {
  goto error;
 }

 r = SSL_CTX_set_min_proto_version(ctx, TLS1_3_VERSION);
 if (r <= 0) {
  goto error;
 }

 x509 = X509_new();
 if (!x509) {
  goto error;
 }

 /* Publish the DID-derived DNS name for TLS hostname verification. */
 names = sk_GENERAL_NAME_new_null();
 dns = a2i_GENERAL_NAME(NULL, NULL, NULL, GEN_DNS, hostname, 0);
 if (!names || !dns || !sk_GENERAL_NAME_push(names, dns)) {
  goto error;
 }
 dns = NULL; /* names owns the entry */
 if (X509_set_version(x509, 2) != 1 ||
     X509_add1_ext_i2d(x509, NID_subject_alt_name, names, 0, 0) != 1 ||
     X509_set_pubkey(x509, pkey) != 1 ||
     !X509_gmtime_adj(X509_get_notBefore(x509), 0) ||
     !X509_time_adj_ex(X509_get_notAfter(x509), 36500, 0, NULL)) {
  goto error;
 }

 name = X509_NAME_new();
 if (!name ||
     X509_NAME_add_entry_by_txt(name, "CN", MBSTRING_ASC,
                               (unsigned char *)hostname, -1, -1, 0) != 1 ||
     X509_NAME_add_entry_by_txt(name, "C", MBSTRING_ASC,
                               (unsigned char *)"UN", -1, -1, 0) != 1 ||
     X509_NAME_add_entry_by_txt(name, "O", MBSTRING_ASC,
                               (unsigned char *)"Mighty Gerbils", -1, -1, 0) != 1 ||
     X509_NAME_add_entry_by_txt(name, "L", MBSTRING_ASC,
                               (unsigned char *)"Internet", -1, -1, 0) != 1 ||
     X509_set_subject_name(x509, name) != 1 ||
     X509_set_issuer_name(x509, name) != 1 ||
     X509_sign(x509, pkey, NULL) <= 0) {
  goto error;
 }

 r = SSL_CTX_use_certificate(ctx, x509);
 if (r <= 0) {
  goto error;
 }

 SSL_CTX_set_verify(ctx, SSL_VERIFY_PEER|SSL_VERIFY_FAIL_IF_NO_PEER_CERT|0, ffi_ssl_verify_self_signed);

 X509_NAME_free(name);
 GENERAL_NAMES_free(names);
 X509_free(x509);
 return ctx;

error:
 GENERAL_NAME_free(dns);
 X509_NAME_free(name);
 GENERAL_NAMES_free(names);
 ERR_print_errors_fp(stderr);
 SSL_CTX_free(ctx);
 if (x509) {
  X509_free(x509);
 }
 return NULL;
}


#ifndef ___GERBIL_FFI_RELEASE_PKEY
#define ___GERBIL_FFI_RELEASE_PKEY
static ___SCMOBJ ffi_release_EVP_PKEY (void *ptr)
{
  EVP_PKEY_free ((EVP_PKEY*)ptr);
  return ___FIX (___NO_ERR);
}
#endif

END-C
)

(def-C-const*
  TLS1_VERSION
  TLS1_1_VERSION
  TLS1_2_VERSION
  TLS1_3_VERSION)

(def-C-type/pointer SSL_METHOD)
(def-C-type/pointer SSL_CTX release: "ffi_release_SSL_CTX")
(def-C-type/pointer SSL     release: "ffi_release_SSL")
(def-C-type/pointer X509    release: "ffi_release_X509")

(def-C-lambda SSL_new (SSL_CTX*) SSL* "ffi_ssl_new")

(def (make-ssl-diagnostic-buffer)
  => :s64vector
  (make-s64vector 3 0))

;; The socket owns a three-word diagnostic buffer. Snapshot a failure before
;; the next TLS operation can overwrite it; successful I/O allocates nothing here.
(defrule (def-ssl-call (name (arg type) ...) raw impl)
  (begin
    (def-C-lambda raw (type ... scheme-object) scheme-object impl)
    (def (name arg ... (detail :- :s64vector))
      (declare (not interrupts-enabled))
      (or (raw arg ... detail)
          [(s64vector-ref detail 0) (s64vector-ref detail 1) (s64vector-ref detail 2)]))))

(def-ssl-call (SSL_connect (ssl SSL*))
  __ssl-connect "ffi_ssl_connect")
(def-ssl-call (SSL_accept (ssl SSL*))
  __ssl-accept "ffi_ssl_accept")
(def-ssl-call (SSL_read (ssl SSL*) (buf scheme-object) (start int) (end int))
  __ssl-read "ffi_ssl_read")
(def-ssl-call (SSL_write (ssl SSL*) (buf scheme-object) (start int) (end int))
  __ssl-write "ffi_ssl_write")
(def-ssl-call (SSL_shutdown (ssl SSL*))
  __ssl-shutdown "ffi_ssl_shutdown")
(def-ssl-call (SSL_set_host (ssl SSL*) (host char-string))
  __ssl-set-host "ffi_ssl_set_host")
(def-ssl-call (SSL_set_fd (ssl SSL*) (fd int))
  __ssl-set-fd "ffi_ssl_set_fd")
(def-C-lambda SSL_get_peer_certificate (SSL*) X509*)

(def-C-lambda make-client-ssl-context/v (int) SSL_CTX* "ffi_client_ssl_ctx")
(def-C-lambda make-insecure-client-ssl-context () SSL_CTX* "ffi_insecure_ssl_ctx")
(def-C-lambda make-server-ssl-context/v (char-string char-string int) SSL_CTX* "ffi_server_ssl_ctx")
(def-C-lambda ssl-context-add-server-name/c (SSL_CTX* char-string SSL_CTX*) int "ffi_ssl_ctx_add_server_name")
(def-C-lambda ssl-context-dns-name-count/c (SSL_CTX*) int "ffi_ssl_ctx_dns_name_count")
(def-C-lambda ssl-context-dns-name/c (SSL_CTX* int) UTF-8-string "ffi_ssl_ctx_dns_name")
(def-C-lambda ssl-context-common-name/c (SSL_CTX*) UTF-8-string "ffi_ssl_ctx_common_name")

;; Mutual TLS for clients and servers. Trust the root in caroot and the
;; authorities in ca-file and ca-path. Both peers must present certificates.
(def-C-lambda make-mutual-tls-context (char-string char-string char-string char-string char-string) SSL_CTX* "ffi_mutual_tls_ctx")

;; aliased from libcrypto
(def-C-type/pointer EVP_PKEY release: "ffi_release_EVP_PKEY")

(def-C-lambda make-self-signed-tls-context (EVP_PKEY* char-string) SSL_CTX* "ffi_self_signed_tls_ctx")

(def-C-lambda X509_get_pubkey (X509*) EVP_PKEY*)
(def-C-lambda X509_get_common_name (X509*) UTF-8-string "ffi_X509_get_common_name")
(def-C-lambda X509_get_san_uris (X509*) char-string "ffi_X509_get_san_uris")
(def-C-lambda X509_read (char-string) X509* "ffi_X509_read"))

  (,(compilation-target? js)
   (export #t)
   (import (only-in :std/os/socket sockets)
           (only-in :std/misc/ports read-all-as-u8vector))

   (def TLS1_VERSION #x301)
   (def TLS1_1_VERSION #x302)
   (def TLS1_2_VERSION #x303)
   (def TLS1_3_VERSION #x304)

   (def tls
     (##inline-host-expression
      "@host2foreign@(@foreign2host@(@1@)(@foreign2host@(@2@)))"
      (include-js "libssl.js") sockets))

   (defrules defpredicates ()
     ((_ (proc property) ...)
      (begin
        (def (proc obj)
          (##inline-host-expression
           "@host2scm@(@1@ instanceof @Foreign@ && @foreign2host@(@1@)?.[@scm2host@(@2@)] !== undefined)"
           obj property))
        ...)))
   (defpredicates
     (SSL_CTX? "context")
     (SSL? "ssl")
     (X509? "validTo"))

   ;; the contents of a file, or of a list of files
   (def (read-files path)
     (if (list? path)
       (map read-files path)
       (call-with-input-file path (cut read-all-as-u8vector <>))))
   ;; => #f for an error, with the message in stderr, like the functions in C
   (defrule (with-files ((name path) ...) body ...)
     (with-catch
      (lambda (exn)
        (display-exception exn (current-error-port))
        #f)
      (lambda ()
        (let ((name (read-files path)) ...)
          body ...))))

   ;; Contexts. These return #f for an error.
   (def (make-client-ssl-context/v version)
     (##inline-host-expression
      "((x) => x ? @host2foreign@(x) : @host2scm@(false))(@foreign2host@(@1@).client(@scm2host@(@2@), true))"
      tls version))
   (def (make-insecure-client-ssl-context)
     (##inline-host-expression
      "((x) => x ? @host2foreign@(x) : @host2scm@(false))(@foreign2host@(@1@).client(undefined, false))"
      tls))
   (def (ssl-context-add-server-name/c ctx name named)
     (error "server names (SNI) are not supported in JavaScript" name))
   (def (ssl-context-dns-name-count/c ctx)
     (error "certificate names are not supported in JavaScript"))
   (def (ssl-context-dns-name/c ctx index)
     (error "certificate names are not supported in JavaScript"))
   (def (ssl-context-common-name/c ctx)
     (error "certificate names are not supported in JavaScript"))
   (def (make-server-ssl-context/v cert-path key-path version)
     (with-files ((cert cert-path) (key key-path))
       (##inline-host-expression
        "((x) => x ? @host2foreign@(x) : @host2scm@(false))(@foreign2host@(@1@).server(@2@.@elems@, @3@.@elems@, @scm2host@(@4@)))"
        tls cert key version)))
   (def (make-mutual-tls-context caroot ca-file ca-path cert-chain-path key-path)
     (with-files ((root caroot)
                  (cert cert-chain-path)
                  (key key-path)
                  (more (append (if ca-file [ca-file] [])
                                (if ca-path
                                  (map (cut path-expand <> ca-path) (directory-files ca-path))
                                  []))))
       (let (ca (u8vector-concatenate [root more ...]))
         (##inline-host-expression
          "((x) => x ? @host2foreign@(x) : @host2scm@(false))(@foreign2host@(@1@).mutual(@2@.@elems@, @3@.@elems@, @4@.@elems@))"
          tls ca cert key))))
   (def (make-self-signed-tls-context key hostname)
     (##inline-host-expression
      "((x) => x ? @host2foreign@(x) : @host2scm@(false))(@foreign2host@(@1@).selfSigned(@foreign2host@(@2@), @scm2host@(@3@)))"
      tls key hostname))

   ;; => a number above 0, SSL_ERROR_WANT_READ, or [result code message] for an error
   (def (tls-result result)
     (cond
      ((vector? result) (vector->list result))
      ((eqv? result -1) SSL_ERROR_WANT_READ)
      (else result)))

   ;; The calls take the socket's diagnostic buffer, as in C, but fill nothing in:
   ;; an error comes back as [result code message] itself.
   (def (make-ssl-diagnostic-buffer)
     (make-s64vector 3 0))

   (def (SSL_new context)
     (##inline-host-expression
      "((x) => x ? @host2foreign@(x) : @host2scm@(false))(@foreign2host@(@1@).make(@foreign2host@(@2@)))"
      tls context))
   (def (SSL_set_fd ssl fd (detail #f))
     (##inline-host-expression
      "(@foreign2host@(@1@).fd = @scm2host@(@2@), @host2scm@(1))" ssl fd))
   (def (SSL_set_host ssl host (detail #f))
     (##inline-host-expression
      "(@foreign2host@(@1@).host = @scm2host@(@2@), @host2scm@(1))" ssl host))
   (def (SSL_connect ssl (detail #f))
     (tls-result (##inline-host-expression
       "@host2scm@(@foreign2host@(@1@).connect(@foreign2host@(@2@)))"
       tls ssl)))
   (def (SSL_accept ssl (detail #f))
     (tls-result (##inline-host-expression
       "@host2scm@(@foreign2host@(@1@).accept(@foreign2host@(@2@)))"
       tls ssl)))
   (def (SSL_read ssl output start end (detail #f))
     (tls-result (##inline-host-expression
       "@host2scm@(@foreign2host@(@1@).read(@foreign2host@(@2@), @3@.@elems@, @scm2host@(@4@), @scm2host@(@5@)))"
       tls ssl output start end)))
   (def (SSL_write ssl input start end (detail #f))
     (tls-result (##inline-host-expression
       "@host2scm@(@foreign2host@(@1@).write(@foreign2host@(@2@), @3@.@elems@, @scm2host@(@4@), @scm2host@(@5@)))"
       tls ssl input start end)))
   (def (SSL_shutdown ssl (detail #f))
     (tls-result (##inline-host-expression
       "@host2scm@(@foreign2host@(@1@).shutdown(@foreign2host@(@2@)))"
       tls ssl)))

   ;; like SSL_ERROR_SYSCALL in C
   (def (SSL_error_is_local code last)
     (eqv? code 5))
   (def (ERR_error_string last)
     (if (string? last) last (number->string last)))

   ;; Certificates
   (def (SSL_get_peer_certificate ssl)
     (##inline-host-expression
      "((x) => x ? @host2foreign@(x) : @host2scm@(false))(@foreign2host@(@1@).certificate(@foreign2host@(@2@)))"
      tls ssl))
   (def (X509_read path)
     (with-files ((bytes path))
       (##inline-host-expression
        "((x) => x ? @host2foreign@(x) : @host2scm@(false))(@foreign2host@(@1@).readCertificate(@2@.@elems@))"
        tls bytes)))
   (def (X509_get_common_name cert)
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).commonName(@foreign2host@(@2@)) ?? false)"
      tls cert))
   (def (X509_get_san_uris cert)
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).uris(@foreign2host@(@2@)) ?? false)"
      tls cert))
   ;; a key for crypto/evp. Only Ed25519 keys have their bytes.
   (def (X509_get_pubkey cert)
     (##inline-host-expression
      "@host2foreign@({ public: @foreign2host@(@1@).publicKey(@foreign2host@(@2@)) })"
      tls cert))))

;; Compatibility with the v0.18 name.
(export (rename: make-mutual-tls-context make-actor-tls-context))
