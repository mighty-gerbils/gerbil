;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Shared memory: a file mapped by several processes (a path under /dev/shm on Linux), seen as a vector of 64-bit
;;; cells that each process reads and changes atomically. For state that copies of one server on the same port share
;;; (a rate limit's counters, a list of refused addresses), with no locks: compare-and-swap and add.
;;; A cell holds a fixnum (to 2^60 - 1 on 64-bit Gambit), so no value is ever a bignum.
(import :std/error
        ./error)
(export shared-memory
        open-shared-memory
        close-shared-memory!
        shared-memory?
        shared-memory-path
        shared-memory-length
        shared-memory-ref
        shared-memory-set!
        shared-memory-cas!
        shared-memory-add!)

(cond-expand
  (,(compilation-target? C)
   (import :std/ffi)
   (C-ffi-macrology)
   (C-include "<sys/types.h>" "<sys/stat.h>" "<sys/mman.h>" "<sys/file.h>" "<fcntl.h>" "<unistd.h>" "<errno.h>" "<stdint.h>")
   (C-declare #<<END-C
/* the mappings, by handle: Scheme holds a small number, never a pointer */
#define GERBIL_SHM_MAX 256
static int64_t *gerbil_shm_base[GERBIL_SHM_MAX];
static size_t gerbil_shm_cells[GERBIL_SHM_MAX];
/* while an open holds the file's lock: its descriptor, and whether the file was new (it had no cells) */
static int gerbil_shm_fd[GERBIL_SHM_MAX];
static char gerbil_shm_new[GERBIL_SHM_MAX];

/* macOS has O_CLOEXEC since 10.7. Without it, a process that starts between the two calls gets the descriptor. */
static int gerbil_shm_open_file (const char *path, int flags, mode_t mode)
{
#ifdef O_CLOEXEC
  return open (path, flags | O_CLOEXEC, mode);
#else
  int fd = open (path, flags, mode);
  if (fd >= 0 && fcntl (fd, F_SETFD, FD_CLOEXEC) < 0) {
    int error = errno;
    close (fd);
    errno = error;
    return -1;
  }
  return fd;
#endif
}

/* the handle (>= 0), or -errno. cells > 0 creates the file when missing; when it has fewer cells, grow > 0
   grows it to that many (new cells are 0), and grow = 0 maps it as it is. A file is never shrunk. cells = 0
   maps the file as it is. The file is locked (flock, exclusive) from before its size is read until
   gerbil_shm_unlock, so that two processes never size it at once: the larger request is the one that stays. */
static int gerbil_shm_open (const char *path, int64_t cells, int grow)
{
  int h, fd, err;
  struct stat st;
  void *base;
  size_t size;
  for (h = 0; h < GERBIL_SHM_MAX && gerbil_shm_base[h]; h++);
  if (h == GERBIL_SHM_MAX) return -EMFILE;
  fd = gerbil_shm_open_file (path, O_RDWR | (cells > 0 ? O_CREAT : 0), 0600);
  if (fd < 0) return -errno;
  while (flock (fd, LOCK_EX) < 0)
    if (errno != EINTR) goto fail;
  if (fstat (fd, &st) < 0) goto fail;
  if (cells == 0 || (st.st_size > 0 && !grow))
    size = (size_t)st.st_size;
  else
    size = (size_t)cells * 8;
  if (size == 0 || size % 8 != 0) { errno = EINVAL; goto fail; }
  if ((size_t)st.st_size < size && ftruncate (fd, size) < 0) goto fail;
  base = mmap (0, size, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
  if (base == MAP_FAILED) goto fail;
  gerbil_shm_base[h] = (int64_t *)base;
  gerbil_shm_cells[h] = size / 8;
  gerbil_shm_fd[h] = fd + 1;            /* 0: no descriptor held */
  gerbil_shm_new[h] = (st.st_size == 0);
  return h;
 fail:
  err = errno;
  close (fd);                            /* and its lock with it */
  return -err;
}

/* release the file's lock, which the open took. Explicitly: the mapping keeps the open file, and the
   lock with it, after the descriptor is closed */
static void gerbil_shm_unlock (int h)
{
  if (h >= 0 && h < GERBIL_SHM_MAX && gerbil_shm_fd[h]) {
    flock (gerbil_shm_fd[h] - 1, LOCK_UN);
    close (gerbil_shm_fd[h] - 1);
    gerbil_shm_fd[h] = 0;
  }
}

static int gerbil_shm_new_p (int h)
{ return h >= 0 && h < GERBIL_SHM_MAX && gerbil_shm_new[h]; }

/* Scheme checks the handle and the index before each call; these checks
   again, so that a handle made by hand reads 0 and writes nothing rather
   than touch memory outside a mapping. */
#define GERBIL_SHM_CELL(h, i) \
  ((h) >= 0 && (h) < GERBIL_SHM_MAX && gerbil_shm_base[h] \
   && (i) >= 0 && (uint64_t)(i) < gerbil_shm_cells[h])

static int64_t gerbil_shm_length (int h)
{ return (h >= 0 && h < GERBIL_SHM_MAX) ? (int64_t)gerbil_shm_cells[h] : 0; }

static int gerbil_shm_close (int h)
{
  int r;
  if (h < 0 || h >= GERBIL_SHM_MAX || !gerbil_shm_base[h]) return 0;
  gerbil_shm_unlock (h);
  r = munmap (gerbil_shm_base[h], gerbil_shm_cells[h] * 8);
  gerbil_shm_base[h] = 0;
  gerbil_shm_cells[h] = 0;
  return r < 0 ? -errno : 0;
}

static int64_t gerbil_shm_ref (int h, int64_t i)
{ return GERBIL_SHM_CELL (h, i) ? __atomic_load_n (&gerbil_shm_base[h][i], __ATOMIC_ACQUIRE) : 0; }

static void gerbil_shm_set (int h, int64_t i, int64_t v)
{ if (GERBIL_SHM_CELL (h, i)) __atomic_store_n (&gerbil_shm_base[h][i], v, __ATOMIC_RELEASE); }

static int gerbil_shm_cas (int h, int64_t i, int64_t old, int64_t new)
{ return GERBIL_SHM_CELL (h, i)
    && __atomic_compare_exchange_n (&gerbil_shm_base[h][i], &old, new, 0, __ATOMIC_ACQ_REL, __ATOMIC_ACQUIRE); }

static int64_t gerbil_shm_add (int h, int64_t i, int64_t n)
{ return GERBIL_SHM_CELL (h, i) ? __atomic_add_fetch (&gerbil_shm_base[h][i], n, __ATOMIC_ACQ_REL) : 0; }
END-C
   )

   (def-C-lambda __shm-open (UTF-8-string int64 int) int "gerbil_shm_open")
   (def-C-lambda __shm-unlock (int) void "gerbil_shm_unlock")
   (def-C-lambda __shm-new? (int) bool "gerbil_shm_new_p")
   (def-C-lambda __shm-length (int) int64 "gerbil_shm_length")
   (def-C-lambda __shm-close (int) int "gerbil_shm_close")
   (def-C-lambda __shm-ref (int int64) int64 "gerbil_shm_ref")
   (def-C-lambda __shm-set (int int64 int64) void "gerbil_shm_set")
   (def-C-lambda __shm-cas (int int64 int64 int64) bool "gerbil_shm_cas")
   (def-C-lambda __shm-add (int int64 int64) int64 "gerbil_shm_add"))
  (,(compilation-target? js)
   (def-js-missing "JavaScript has no shared memory"
     __shm-open __shm-unlock __shm-new? __shm-length __shm-close
     __shm-ref __shm-set __shm-cas __shm-add)))

(defstruct shared-memory
  ((handle :- :fixnum)
   (path   :- :string)
   (length :- :fixnum)
   (open?  :- :boolean))
  final: #t)

;; one open at a time in this process: the file's lock is per open, so two threads of
;; one process opening the same path would otherwise wait on each other for good
(def open-mutex (make-mutex 'open-shared-memory))

;; Map the file at path. cells: create it when missing, with that many cells of 0; grow it to that many when
;; smaller, unless grow: is #f (then it is mapped as it is). Without cells, map an existing file whole. Every
;; process that maps the same path sees the same cells. The file is locked while it is sized and mapped, and
;; while setup runs, called with the mapping and whether the file was new (it had no cells): another process
;; opening it waits until then.
(def (open-shared-memory (path : :string)
                         cells: (cells : :fixnum := 0)
                         grow: (grow? : :boolean := #t)
                         setup: (setup : (Maybe :procedure) := #f))
  => shared-memory
  (unless (fx>= cells 0)
    (raise-bad-argument open-shared-memory "a nonnegative number of cells" cells))
  (with-lock open-mutex
    (lambda ()
      (let (h (:- (__shm-open path cells (if grow? 1 0)) :fixnum))
        (when (fx< h 0)
          (raise-os-error open-shared-memory h path))
        (let (m (shared-memory h path (:- (__shm-length h) :fixnum) #t))
          (try
           (when setup
             (setup m (:- (__shm-new? h) :boolean)))
           m
           (catch (e)
             (close-shared-memory! m)
             (raise e))
           (finally
            (__shm-unlock h))))))))

;; Unmap it (the file stays, for the other processes; delete it when none needs it).
(def (close-shared-memory! (m : shared-memory))
  => :void
  (when m.open?
    (set! m.open? #f)
    (let (r (:- (__shm-close m.handle) :fixnum))
      (when (fx< r 0)
        (raise-os-error close-shared-memory! r m.path)))))

;; a cell's value, which another program may have written outside the
;; fixnums, or a sum that left them
(def (cell-value (who : :symbol) (m : shared-memory) (i : :fixnum) v)
  => :fixnum
  (if (fixnum? v)
    v
    (raise-bad-argument who "a cell value within the fixnums" m.path i v)))

;; an open mapping and an index in it, or an error
(def (check-cell! (who : :symbol) (m : shared-memory) (i : :fixnum))
  => :void
  (cond
   ((not m.open?) (raise-bad-argument who "an open shared memory" m.path))
   ((not (and (fx>= i 0) (fx< i m.length))) (raise-bad-argument who "a cell index in range" i m.length))
   (else (void))))

(def (shared-memory-ref (m : shared-memory) (i : :fixnum))
  => :fixnum
  (check-cell! 'shared-memory-ref m i)
  (cell-value 'shared-memory-ref m i (__shm-ref m.handle i)))

(def (shared-memory-set! (m : shared-memory) (i : :fixnum) (v : :fixnum))
  => :void
  (check-cell! 'shared-memory-set! m i)
  (__shm-set m.handle i v)
  (void))

;; set cell i to new if it holds old; #t when it did
(def (shared-memory-cas! (m : shared-memory) (i : :fixnum) (old : :fixnum) (new : :fixnum))
  => :boolean
  (check-cell! 'shared-memory-cas! m i)
  (:- (__shm-cas m.handle i old new) :boolean))

;; add n to cell i; its new value
(def (shared-memory-add! (m : shared-memory) (i : :fixnum) (n : :fixnum))
  => :fixnum
  (check-cell! 'shared-memory-add! m i)
  (cell-value 'shared-memory-add! m i (__shm-add m.handle i n)))
