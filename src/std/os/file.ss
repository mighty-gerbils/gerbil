;;; -*- Gerbil -*-
;;; © vyzo
;;; OS File Devices
(import :std/error
        ./error
        ./device
        ./fcntl)
(export #t)

(defstruct (FileDevice OSDevice)
  ((path :- :string))
  print: (path))

(def (open-file-device (path  : :string)
                       (flags : :fixnum)
                       (mode  : :fixnum)
                       noatime: (noatime? : :boolean := #t))
  => FileDevice
  (let* ((flags
          (cond-expand
            (linux (fxior flags O_NONBLOCK O_CLOEXEC (if noatime? O_NOATIME 0)))
            (else flags)))
         (fd (do-syscall (__open-path path flags mode)))
         (_
          (cond-expand
            ((not linux)
             (with-error (__close-fd fd)
               (fcntl-setfl! fd O_NONBLOCK)
               (fcntl-setfd! fd FD_CLOEXEC)))
            (else (void))))
         (dir (file-raw-device-direction flags))
         (raw
          (with-error (__close-fd fd)
            (__open-raw-device 'file fd dir))))
    (FileDevice raw fd dir path)))

(def (file-device-seek (dev : FileDevice) (pos : :integer) (whence : :fixnum))
  => :integer
  (do-check-device-open file-device-seek dev
    (: (do-syscall64 (__lseek dev.fd pos whence))
       :integer)))

(def (file-device-sync (dev : FileDevice))
  => :fixnum
  (do-check-device-open file-device-sync dev
    (do-syscall (__fsync dev.fd))))

;; Process-wide directory changes, unlike Gambit's thread-local current-directory.
(def (chdir (path : :string))
  => :fixnum
  (do-syscall (__chdir-syscall path)))

(def (fchdir (fd : :fixnum))
  => :fixnum
  (do-syscall (__fchdir-syscall fd)))

(def (file-accessible? (path : :string)
                       (mode : :fixnum))
  => :boolean
  (fxzero? (__access-syscall path mode)))

(def (file-raw-device-direction (flags : :fixnum))
  => :fixnum
  (let (dir (fxand flags #b11))
    (cond
     ((fx= dir O_RDWR)
      DIRECTION-INOUT)
     ((fx= dir O_RDONLY)
      DIRECTION-IN)
     ((fx= dir O_WRONLY)
      DIRECTION-OUT)
     (else
      (raise-bad-argument file-raw-device-direction "direction control flags" flags)))))

(cond-expand
  (,(compilation-target? C)
   (import :std/ffi)
   (C-ffi-macrology)
   (C-include "<sys/types.h>"
              "<unistd.h>"
              "<fcntl.h>"
              "<errno.h>")

   (def-C-const*
     O_RDONLY
     O_WRONLY
     O_RDWR
     SEEK_SET
     SEEK_CUR
     SEEK_END)

   (cond-expand
     (linux
      (def-C-const*
        SEEK_DATA
        SEEK_HOLE)))

   (def-C-syscall (__open (path  :- :u8vector)
                          (flags :- :fixnum)
                          (mode  :- :fixnum))
     "open(___arg1, ___arg2, ___arg3)")

   (def-C-lambda (__lseek (fd     : int)
                     (offset : int64)
                     (whence : int))
     => int64
     "___result = ({off_t _r = lseek(___arg1, ___arg2, ___arg3); (_r<0) ? (-errno) : _r;});")

   (def-C-syscall (__fsync (fd :- :fixnum))
     "fsync(___arg1)")

   (def (__open-path (path  :- :string)
                     (flags :- :fixnum)
                     (mode  :- :fixnum))
     => :fixnum
     (__open (string->c-string path) flags mode))

   (cond-expand
     (linux
      (C-include "<sys/stat.h>" "<sys/syscall.h>")
      (C-declare #<<END-C
/* musl has struct statx in <sys/stat.h>, and glibc too since 2.28 */
#ifndef STATX_TYPE
#include <linux/stat.h>
#endif
static int gerbil_same_mount(const char *first, const char *second)
{
#if defined(SYS_statx) && defined(STATX_MNT_ID)
  struct statx a, b;
  if (syscall(SYS_statx, AT_FDCWD, first, AT_SYMLINK_NOFOLLOW, STATX_MNT_ID, &a) < 0 ||
      syscall(SYS_statx, AT_FDCWD, second, AT_SYMLINK_NOFOLLOW, STATX_MNT_ID, &b) < 0)
    return -errno;
  if ((a.stx_mask & b.stx_mask & STATX_MNT_ID) != 0)
    return a.stx_mnt_id == b.stx_mnt_id;
#endif
  return -ENOTSUP;
}
END-C
      ))
     ((or darwin freebsd openbsd netbsd)
      (C-include "<sys/param.h>" "<sys/mount.h>" "<string.h>")
      (C-declare #<<END-C
#ifdef __NetBSD__
#include <sys/statvfs.h>
#define gerbil_statfs statvfs
#else
#define gerbil_statfs statfs
#endif
static int gerbil_same_mount(const char *first, const char *second)
{
  struct gerbil_statfs a, b;
  if (gerbil_statfs(first, &a) < 0 || gerbil_statfs(second, &b) < 0)
    return -errno;
  return strcmp(a.f_mntonname, b.f_mntonname) == 0;
}
END-C
      ))
     (else
      (C-declare "static int gerbil_same_mount(const char *a, const char *b) { return -ENOTSUP; }")))

   (def-C-lambda same-mount-syscall (nonnull-UTF-8-string nonnull-UTF-8-string) int "gerbil_same_mount")

   ;; Compare mount instances, including bind mounts on the same device.
   ;; Callers traversing physical directories should skip symbolic links.
   (def (same-file-mount? (first : :string) (second : :string))
     => :boolean
     (not (fxzero? (do-syscall (same-mount-syscall first second)))))

   (def-C-const*
     F_OK
     R_OK
     W_OK
     X_OK)

   (def-C-lambda (__chdir-syscall (path : nonnull-UTF-8-string))
     => int
     "___result = chdir(___arg1) < 0 ? -errno : 0;")

   (def-C-syscall (__fchdir-syscall (fd :- :fixnum))
     "fchdir(___arg1)")

   (def-C-lambda (__access-syscall (path : nonnull-UTF-8-string)
                                 (mode : int))
     => int
     "___result = access(___arg1, ___arg2) < 0 ? -errno : 0;"))
  (,(compilation-target? js)
   (def-js-const* O_RDONLY O_WRONLY O_RDWR)
   (def SEEK_SET 0)
   (def SEEK_CUR 1)
   (def SEEK_END 2)
   (def F_OK 0)
   (def R_OK 4)
   (def W_OK 2)
   (def X_OK 1)
   (def-js-syscall (__access-syscall (path :- :string) (mode :- :fixnum))
     "fs.accessSync(@scm2host@(@1@), @scm2host@(@2@))")
   ;; not in JavaScript: a process has no directory of its own to change there
   (def-js-syscall (__chdir-syscall (path :- :string))
     "(() => { throw Object.assign(new Error('ENOSYS'), { code: 'ENOSYS' }); })()")
   (def-js-syscall (__fchdir-syscall (fd :- :fixnum))
     "(() => { throw Object.assign(new Error('ENOSYS'), { code: 'ENOSYS' }); })()")
   (def (same-file-mount? first second)
     (error "same-file-mount? is not available in JavaScript"))

   (def (__open-path path flags mode)
     (__open/files __open-files path flags mode))

   (def-js-syscall (__open/files (files :- :t)
                                 (path  :- :string)
                                 (flags :- :fixnum)
                                 (mode  :- :fixnum))
     "((flags) => { const fd = fs.openSync(@scm2host@(@2@), flags, @scm2host@(@4@)); if (fs.fstatSync(fd).isFile()) @1@.set(fd, { pos: 0, append: (flags & fs.constants.O_APPEND) !== 0 }); return fd; })(@scm2host@(@3@))")

   ;; the offset and the result are flonums, because they can be larger than a fixnum
   (def (__lseek fd offset whence)
     (inexact->exact (__lseek/files __open-files fd (exact->inexact offset) whence)))

   (def-js-syscall (__lseek/files (files  :- :t)
                                  (fd     :- :fixnum)
                                  (offset :- :flonum)
                                  (whence :- :fixnum))
     "((fd, file) => { const size = fs.fstatSync(fd).size; const fail = (code) => { throw Object.assign(new Error(code), { code }); }; if (!file) fail('EINVAL'); const pos = [0, file.pos, size][@scm2host@(@4@)] + @scm2host@(@3@); if (!(pos >= 0)) fail('EINVAL'); return file.pos = pos; })(@scm2host@(@2@), @1@.get(@scm2host@(@2@)))")

   (def-js-syscall (__fsync (fd :- :fixnum))
     "fs.fsyncSync(@scm2host@(@1@))")))
