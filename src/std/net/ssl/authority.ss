;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; A certificate authority of one's own, and a server context that issues a certificate for each name as a client asks
;;; for it: TLS for development and internal networks, with nothing to prepare for a new name. A client trusts every
;;; name by trusting the authority's root certificate.
(import :std/error
        (only-in :std/encoding/utf8 string-utf8-length)
        :std/ffi)
(export make-certificate-authority!
        make-issuing-ssl-context)

(C-ffi-macrology)
(C-include "<sys/types.h>" "<sys/stat.h>" "<sys/socket.h>" "<netinet/in.h>" "<arpa/inet.h>"
           "<ctype.h>" "<errno.h>" "<fcntl.h>" "<stdio.h>" "<stdlib.h>" "<string.h>" "<time.h>" "<unistd.h>"
           "<openssl/bio.h>" "<openssl/bn.h>" "<openssl/ec.h>" "<openssl/err.h>" "<openssl/evp.h>"
           "<openssl/pem.h>" "<openssl/rand.h>" "<openssl/ssl.h>" "<openssl/x509.h>" "<openssl/x509v3.h>")
(C-declare #<<END-C
/* what the last call here failed at. Scheme reads it with interrupts disabled, before another call. */
static char ffi_ca_message[1024];

static void ffi_ca_fail(const char *what, const char *path, const char *why)
{
 snprintf(ffi_ca_message, sizeof ffi_ca_message, "%s%s%s%s%s",
          what, path ? " " : "", path ? path : "", why ? ": " : "", why ? why : "");
}

static const char *ffi_ca_openssl_reason(void)
{
 const char *why = ERR_reason_error_string(ERR_peek_last_error());
 return why ? why : "OpenSSL failed";
}

static ___SCMOBJ ffi_ca_release_SSL_CTX(void *ptr)
{
 SSL_CTX_free((SSL_CTX *)ptr);
 return ___FIX(___NO_ERR);
}

/* the default asks on the terminal */
static int ffi_ca_no_password(char *buf, int size, int rwflag, void *arg)
{
 return -1;
}

static int ffi_ca_extension(X509 *cert, X509 *issuer, int nid, const char *value)
{
 X509V3_CTX ctx;
 X509_EXTENSION *ext;
 int r;
 X509V3_set_ctx_nodb(&ctx);
 X509V3_set_ctx(&ctx, issuer, cert, NULL, NULL, 0);
 ext = X509V3_EXT_conf_nid(NULL, &ctx, nid, (char *)value);
 if (!ext) {
  return 0;
 }
 r = X509_add_ext(cert, ext, -1);
 X509_EXTENSION_free(ext);
 return r == 1;
}

/* a certificate of version 3 for the key, with a serial number of 127 random bits, valid from an hour ago (clocks
   differ) for so many seconds from now */
static X509 *ffi_ca_blank(EVP_PKEY *key, long seconds)
{
 unsigned char bytes[16];
 BIGNUM *serial = NULL;
 X509 *cert = X509_new();
 if (cert
     && RAND_bytes(bytes, sizeof bytes) == 1
     && (bytes[0] = (bytes[0] & 0x7f) | 0x40)
     && (serial = BN_bin2bn(bytes, sizeof bytes, NULL))
     && BN_to_ASN1_INTEGER(serial, X509_get_serialNumber(cert))
     && X509_set_version(cert, 2) == 1
     && X509_gmtime_adj(X509_getm_notBefore(cert), -3600)
     && X509_time_adj_ex(X509_getm_notAfter(cert), (int)(seconds / 86400), seconds % 86400, NULL)
     && X509_set_pubkey(cert, key) == 1) {
  BN_free(serial);
  return cert;
 }
 BN_free(serial);
 X509_free(cert);
 return NULL;
}

static const EVP_MD *ffi_ca_digest(EVP_PKEY *key)
{
 /* EdDSA hashes within the signature and takes no digest. */
 if (EVP_PKEY_is_a(key, "ED25519") || EVP_PKEY_is_a(key, "ED448")) {
  return NULL;
 }
 if (EVP_PKEY_is_a(key, "EC") && EVP_PKEY_get_bits(key) == 384) {
  return EVP_sha384();
 }
 return EVP_sha256();
}

/* macOS has O_CLOEXEC since 10.7. Without it, a process that starts between the two calls gets the descriptor.
   The file is always new (O_EXCL), so the one to remove after a failure is ours. */
static int ffi_ca_create (const char *path, mode_t mode)
{
  int flags = O_WRONLY | O_CREAT | O_EXCL;
#ifdef O_CLOEXEC
  return open (path, flags | O_CLOEXEC, mode);
#else
  int fd = open (path, flags, mode);
  if (fd >= 0 && fcntl (fd, F_SETFD, FD_CLOEXEC) < 0) {
    int error = errno;
    close (fd);
    unlink (path);
    errno = error;
    return -1;
  }
  return fd;
#endif
}

/* write a key or a certificate to a file that must not exist yet; 0 when it fails, and then no file is left */
static int ffi_ca_write(const char *path, mode_t mode, EVP_PKEY *key, X509 *cert)
{
 int ok, err, fd = ffi_ca_create(path, mode);
 FILE *file;
 if (fd < 0) {
  ffi_ca_fail("cannot make", path, strerror(errno));
  return 0;
 }
 file = fdopen(fd, "w");
 if (!file) {
  err = errno;
  close(fd);
  unlink(path);
  ffi_ca_fail("cannot write", path, strerror(err));
  return 0;
 }
 errno = 0;
 ok = key ? PEM_write_PKCS8PrivateKey(file, key, NULL, NULL, 0, NULL, NULL) : PEM_write_X509(file, cert);
 ok = ok && fflush(file) == 0 && fsync(fd) == 0;
 err = errno;
 if (fclose(file) != 0 && ok) {
  err = errno;
  ok = 0;
 }
 if (!ok) {
  unlink(path);
  ffi_ca_fail("cannot write", path, err ? strerror(err) : ffi_ca_openssl_reason());
 }
 return ok;
}

static int ffi_ca_make(const char *cert_path, const char *key_path, const char *name, int days)
{
 EVP_PKEY *key = NULL;
 X509 *cert = NULL;
 X509_NAME *subject = NULL;
 int ok = 0;
 ERR_clear_error();
 key = EVP_EC_gen("P-384");
 cert = key ? ffi_ca_blank(key, 86400L * days) : NULL;
 subject = X509_NAME_new();
 if (!cert || !subject
     || X509_NAME_add_entry_by_txt(subject, "CN", MBSTRING_UTF8, (const unsigned char *)name, -1, -1, 0) != 1
     || X509_set_subject_name(cert, subject) != 1
     || X509_set_issuer_name(cert, subject) != 1
     /* No intermediate CAs in the chain. */
     || !ffi_ca_extension(cert, cert, NID_basic_constraints, "critical,CA:TRUE,pathlen:0")
     || !ffi_ca_extension(cert, cert, NID_key_usage, "critical,keyCertSign,cRLSign")
     || !ffi_ca_extension(cert, cert, NID_subject_key_identifier, "hash")
     || X509_sign(cert, key, ffi_ca_digest(key)) <= 0) {
  ffi_ca_fail("cannot make the authority's certificate", NULL, ffi_ca_openssl_reason());
 } else if (ffi_ca_write(key_path, 0600, key, NULL)) {
  ok = ffi_ca_write(cert_path, 0644, NULL, cert);
  if (!ok) {
   unlink(key_path);
  }
 }
 X509_NAME_free(subject);
 X509_free(cert);
 EVP_PKEY_free(key);
 return ok;
}

/* The issuer: what a context that issues certificates keeps, freed with it. All its certificates are for one key, made
   with the context and never written. The certificates issued are kept, the one used last first, and at most
   FFI_CA_KEPT of them: a client chooses the names, so their number has no other limit. */
#define FFI_CA_KEPT 256
#define FFI_CA_LIFETIME (7 * 86400L)
#define FFI_CA_NAME 254

struct ffi_ca_issued {
 char name[FFI_CA_NAME];
 X509 *cert;
 time_t made;
 struct ffi_ca_issued *next;
};

struct ffi_ca_issuer {
 X509 *cert;
 EVP_PKEY *key;
 EVP_PKEY *leaf_key;
 struct ffi_ca_issued *issued;
};

static int ffi_ca_index = -1;

static void ffi_ca_free(void *parent, void *ptr, CRYPTO_EX_DATA *ad, int idx, long argl, void *argp)
{
 struct ffi_ca_issuer *issuer = ptr;
 struct ffi_ca_issued *issued, *next;
 if (!issuer) {
  return;
 }
 for (issued = issuer->issued; issued; issued = next) {
  next = issued->next;
  X509_free(issued->cert);
  free(issued);
 }
 X509_free(issuer->cert);
 EVP_PKEY_free(issuer->key);
 EVP_PKEY_free(issuer->leaf_key);
 free(issuer);
}

/* a DNS name, in lower case into out; 0 for one that no certificate should carry. It comes from the client. */
static int ffi_ca_dns_name(const char *name, char *out)
{
 size_t i, label = 0, len = strlen(name);
 if (len == 0 || len >= FFI_CA_NAME) {
  return 0;
 }
 for (i = 0; i < len; i++) {
  unsigned char c = name[i];
  if (c == '.') {
   if (label == 0 || name[i - 1] == '-') {
    return 0;
   }
   label = 0;
  } else {
   if (!(c < 128 && (isalnum(c) || c == '_' || (c == '-' && label > 0))) || ++label > 63) {
    return 0;
   }
  }
  out[i] = (c >= 'A' && c <= 'Z') ? c + 32 : c;
 }
 out[len] = 0;
 return label > 0 && name[len - 1] != '-';
}

/* the address the client connected to, as text into out */
static int ffi_ca_own_address(SSL *ssl, char *out)
{
 union { struct sockaddr sa; struct sockaddr_in in; struct sockaddr_in6 in6; struct sockaddr_storage any; } addr;
 socklen_t len = sizeof addr;
 int fd = SSL_get_fd(ssl);
 if (fd < 0 || getsockname(fd, &addr.sa, &len) < 0) {
  return 0;
 }
 if (addr.sa.sa_family == AF_INET) {
  return inet_ntop(AF_INET, &addr.in.sin_addr, out, FFI_CA_NAME) != NULL;
 }
 if (addr.sa.sa_family == AF_INET6) {
  /* a client of IPv4 on a listener of both */
  if (IN6_IS_ADDR_V4MAPPED(&addr.in6.sin6_addr)) {
   return inet_ntop(AF_INET, (unsigned char *)&addr.in6.sin6_addr + 12, out, FFI_CA_NAME) != NULL;
  }
  return inet_ntop(AF_INET6, &addr.in6.sin6_addr, out, FFI_CA_NAME) != NULL;
 }
 return 0;
}

/* the name the certificate is for: one DNS name, or an address */
static int ffi_ca_subject_alt_name(X509 *cert, const char *name)
{
 unsigned char ip[16];
 int r = 0, type = inet_pton(AF_INET, name, ip) == 1 || inet_pton(AF_INET6, name, ip) == 1 ? GEN_IPADD : GEN_DNS;
 GENERAL_NAMES *names = GENERAL_NAMES_new();
 GENERAL_NAME *entry = a2i_GENERAL_NAME(NULL, NULL, NULL, type, (char *)name, 0);
 if (names && entry && sk_GENERAL_NAME_push(names, entry)) {
  entry = NULL;                         /* names owns it */
  /* critical: the certificate has no subject (RFC 5280, 4.2.1.6) */
  r = X509_add1_ext_i2d(cert, NID_subject_alt_name, names, 1, 0) == 1;
 }
 GENERAL_NAME_free(entry);
 GENERAL_NAMES_free(names);
 return r;
}

static X509 *ffi_ca_issue(struct ffi_ca_issuer *issuer, const char *name)
{
 X509 *cert = ffi_ca_blank(issuer->leaf_key, FFI_CA_LIFETIME);
 if (cert
     && X509_set_issuer_name(cert, X509_get_subject_name(issuer->cert)) == 1
     && ffi_ca_subject_alt_name(cert, name)
     && ffi_ca_extension(cert, issuer->cert, NID_basic_constraints, "critical,CA:FALSE")
     && ffi_ca_extension(cert, issuer->cert, NID_key_usage, "critical,digitalSignature")
     && ffi_ca_extension(cert, issuer->cert, NID_ext_key_usage, "serverAuth")
     && ffi_ca_extension(cert, issuer->cert, NID_authority_key_identifier, "keyid")
     && X509_sign(cert, issuer->key, ffi_ca_digest(issuer->key)) > 0) {
  return cert;
 }
 X509_free(cert);
 return NULL;
}

/* the certificate for a name: the one issued before until half its life is over, else a new one */
static X509 *ffi_ca_certificate(struct ffi_ca_issuer *issuer, const char *name)
{
 struct ffi_ca_issued **link, *found = NULL;
 time_t now = time(NULL);
 X509 *cert;
 int count = 0;
 for (link = &issuer->issued; *link; link = &(*link)->next) {
  /* the one for this name, or else the last when there is no room for another */
  if (strcmp((*link)->name, name) == 0 || ++count == FFI_CA_KEPT) {
   found = *link;
   *link = found->next;
   break;
  }
 }
 if (!found || strcmp(found->name, name) != 0
     || now < found->made || now - found->made > FFI_CA_LIFETIME / 2) {
  cert = ffi_ca_issue(issuer, name);
  if (cert && !found) {
   found = calloc(1, sizeof *found);
  }
  if (!cert || !found) {
   X509_free(cert);
   if (found) {
    X509_free(found->cert);
    free(found);
   }
   return NULL;
  }
  X509_free(found->cert);
  found->cert = cert;
  found->made = now;
  strcpy(found->name, name);
 }
 found->next = issuer->issued;
 issuer->issued = found;
 return found->cert;
}

/* OpenSSL calls it once the client's hello is read, after the callback of the server names: a name with a context of
   its own (ssl-context-add-server-name!) has left this context's certificates, and this callback with them. */
static int ffi_ca_callback(SSL *ssl, void *arg)
{
 struct ffi_ca_issuer *issuer = arg;
 const char *asked = SSL_get_servername(ssl, TLSEXT_NAMETYPE_host_name);
 char name[FFI_CA_NAME];
 X509 *cert;
 /* a client asks for no name when it connects to an address */
 if (!(asked ? ffi_ca_dns_name(asked, name) : ffi_ca_own_address(ssl, name))) {
  return 0;
 }
 cert = ffi_ca_certificate(issuer, name);
 return cert
  && SSL_use_certificate(ssl, cert) == 1
  && SSL_use_PrivateKey(ssl, issuer->leaf_key) == 1;
}

static X509 *ffi_ca_read_certificate(const char *path)
{
 X509 *cert = NULL;
 BIO *in = BIO_new_file(path, "r");
 if (in) {
  cert = PEM_read_bio_X509(in, NULL, ffi_ca_no_password, NULL);
  BIO_free(in);
 }
 if (!cert) {
  ffi_ca_fail("cannot read the authority's certificate", path, ffi_ca_openssl_reason());
 }
 return cert;
}

static EVP_PKEY *ffi_ca_read_key(const char *path)
{
 EVP_PKEY *key = NULL;
 BIO *in = BIO_new_file(path, "r");
 if (in) {
  key = PEM_read_bio_PrivateKey(in, NULL, ffi_ca_no_password, NULL);
  BIO_free(in);
 }
 if (!key) {
  ffi_ca_fail("cannot read the authority's key", path, ffi_ca_openssl_reason());
 }
 return key;
}

static SSL_CTX *ffi_ca_context(const char *cert_path, const char *key_path, int min_protocol_version)
{
 struct ffi_ca_issuer *issuer = calloc(1, sizeof *issuer);
 SSL_CTX *ctx = NULL;
 X509 *cert;
 int days, seconds;
 ERR_clear_error();
 if (!issuer) {
  ffi_ca_fail("out of memory", NULL, NULL);
  return NULL;
 }
 if (!(cert = issuer->cert = ffi_ca_read_certificate(cert_path))
     || !(issuer->key = ffi_ca_read_key(key_path))) {
  goto fail;
 }
 if (X509_check_ca(cert) != 1) {
  ffi_ca_fail("not an authority's certificate:", cert_path, NULL);
  goto fail;
 }
 if (X509_check_private_key(cert, issuer->key) != 1) {
  ffi_ca_fail("the authority's key is not its certificate's:", key_path, NULL);
  goto fail;
 }
 /* Elapsed time since the start and remaining time until expiry. */
 if (ASN1_TIME_diff(&days, &seconds, X509_get0_notBefore(cert), NULL) != 1 || days < 0 || seconds < 0) {
  ffi_ca_fail("the authority's certificate is not yet valid:", cert_path, NULL);
  goto fail;
 }
 if (ASN1_TIME_diff(&days, &seconds, NULL, X509_get0_notAfter(cert)) != 1
     || (days <= 0 && seconds <= 0)) {
  ffi_ca_fail("the authority's certificate has expired:", cert_path, NULL);
  goto fail;
 }
 /* the index of the issuer on a context, made on first use */
 if (ffi_ca_index < 0) {
  ffi_ca_index = SSL_CTX_get_ex_new_index(0, NULL, NULL, NULL, ffi_ca_free);
 }
 if (ffi_ca_index < 0
     || !(issuer->leaf_key = EVP_EC_gen("P-384"))
     || !(ctx = SSL_CTX_new(TLS_server_method()))
     || SSL_CTX_set_min_proto_version(ctx, min_protocol_version) != 1
     || SSL_CTX_set_ex_data(ctx, ffi_ca_index, issuer) != 1) {
  ffi_ca_fail("cannot make the TLS context", NULL, ffi_ca_openssl_reason());
  goto fail;
 }
 SSL_CTX_set_verify(ctx, SSL_VERIFY_NONE, NULL);
 SSL_CTX_set_cert_cb(ctx, ffi_ca_callback, issuer);
 return ctx;

fail:
 SSL_CTX_free(ctx);                     /* it doesn't have the issuer yet */
 ffi_ca_free(NULL, issuer, NULL, 0, 0, NULL);
 return NULL;
}
END-C
)

(def-C-type/pointer SSL_CTX release: "ffi_ca_release_SSL_CTX")
(def-C-const* TLS1_2_VERSION)

(def-C-lambda authority-message/c () UTF-8-string "___return(ffi_ca_message);")
(def-C-lambda make-authority/c (char-string char-string UTF-8-string int) bool "ffi_ca_make")
(def-C-lambda make-issuing-context/c (char-string char-string int) SSL_CTX* "ffi_ca_context")

;; the result of a call in C, or the error it left a message for, read before another thread can call
(defrule (with-authority-error where call)
  (let (result (let ()
                 (declare (not interrupts-enabled))
                 (or call (authority-message/c))))
    (if (string? result)
      (raise-io-error where result)
      result)))

;; Make a certificate authority: a key, in a file that only its owner can read, and the certificate to give to clients.
;; Neither file may exist yet: an authority is never replaced.
(def (make-certificate-authority! (cert-path : :string)
                                  (key-path  : :string)
                                  name: (name : :string := "Gerbil local authority")
                                  days: (days : :fixnum := 3650))
  => :void
  (unless (<= 1 (string-utf8-length name) 64)
    (raise-bad-argument make-certificate-authority! "a name of 1 to 64 bytes" name))
  (unless (fx<= 1 days 36500)
    (raise-bad-argument make-certificate-authority! "a number of days from 1 to 36500" days))
  (with-authority-error make-certificate-authority!
    (make-authority/c cert-path key-path name days))
  (void))

;; A context for a server that has a certificate for any name: one is issued by the authority as a client asks for it.
(def (make-issuing-ssl-context (cert-path : :string)
                               (key-path  : :string)
                               (min-protocol-version : :fixnum := TLS1_2_VERSION))
  => (:- :foreign)
  (with-authority-error make-issuing-ssl-context
    (make-issuing-context/c cert-path key-path min-protocol-version)))
