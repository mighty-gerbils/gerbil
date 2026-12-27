/* Copyright Gerbil contributors.
 * Single-threaded monitor. Spawned as a fresh executable, never forked from
 * the Scheme runtime. fd 3 is the owner channel; fd 4 carries status records.
 * The payload inherits only stdin/stdout/stderr, never either control endpoint.
 */
#define _GNU_SOURCE 1
#ifdef __APPLE__
#define _DARWIN_C_SOURCE 1
#endif
#include <sys/types.h>
#include <sys/wait.h>
#include <sys/ioctl.h>
#include <sys/resource.h>
#include <unistd.h>
#include <fcntl.h>
#include <signal.h>
#include <poll.h>
#include <stdint.h>
#include <stdlib.h>
#include <errno.h>
#include <time.h>
#include <string.h>
#ifdef __APPLE__
#include <sys/sysctl.h>
#endif
#ifdef __linux__
#include <dirent.h>
#include <linux/magic.h>
#include <stdio.h>
#include <sys/stat.h>
#include <sys/vfs.h>
#include <sys/syscall.h>
#endif

static int wake_fd = -1;
static void wake_child(int signo) {
  int saved = errno;
  unsigned char byte = 0;
  (void)signo;
  if (wake_fd >= 0) {
    /* EAGAIN means a wakeup is already pending. */
    while (write(wake_fd, &byte, 1) < 0 && errno == EINTR) {}
  }
  errno = saved;
}

static int send_event(int kind, int value) {
  int32_t event[2] = {kind, value};
  const char *p = (const char *)event;
  size_t left = sizeof event;
  while (left) {
    ssize_t n = write(4, p, left);
    if (n < 0 && errno == EINTR) continue;
    if (n <= 0) return -1;
    p += n; left -= (size_t)n;
  }
  return 0;
}

#ifdef __linux__
static int send_text(int kind, const char *text, size_t length) {
  if (send_event(kind, (int)length) < 0) return -1;
  while (length) {
    ssize_t n = write(4, text, length);
    if (n < 0 && errno == EINTR) continue;
    if (n <= 0) return -1;
    text += n;
    length -= (size_t)n;
  }
  return 0;
}
#endif

static int read_exact(int fd, void *buffer, size_t length) {
  char *p = buffer;
  while (length) {
    ssize_t n = read(fd, p, length);
    if (n < 0 && errno == EINTR) continue;
    if (n <= 0) { if (n == 0) errno = EPIPE; return -1; }
    p += n; length -= (size_t)n;
  }
  return 0;
}

/* Private startup message: native uint32 count, then length + UTF-8 bytes for
 * each entry. Reading happens before any payload exists. */
static char **read_environment(void) {
  uint32_t count, length;
  if (read_exact(3, &count, sizeof count) < 0) return NULL;
  if ((uint64_t)count + 1 > SIZE_MAX / sizeof(char *)) { errno = E2BIG; return NULL; }
  char **env = calloc((size_t)count + 1, sizeof(char *));
  if (!env) return NULL;
  for (uint32_t i = 0; i < count; ++i) {
    if (read_exact(3, &length, sizeof length) < 0) goto failed;
    if ((uint64_t)length + 1 > SIZE_MAX) { errno = E2BIG; goto failed; }
    env[i] = malloc((size_t)length + 1);
    if (!env[i]) goto failed;
    if (read_exact(3, env[i], length) < 0) goto failed;
    env[i][length] = 0;
  }
  return env;
failed: {
    int error = errno;
    for (uint32_t i = 0; i < count; ++i) free(env[i]);
    free(env); errno = error; return NULL;
  }
}

static int64_t milliseconds(void) {
  struct timespec ts;
  if (clock_gettime(CLOCK_MONOTONIC, &ts) < 0) _exit(125);
  return (int64_t)ts.tv_sec * 1000 + ts.tv_nsec / 1000000;
}

static void close_extra(void) {
  /* Run only in the fresh, single-threaded helper. */
#if defined(__linux__) && defined(SYS_close_range)
  if (syscall(SYS_close_range, 5, ~0U, 0) == 0) return;
#elif defined(__FreeBSD__) || defined(__OpenBSD__) || defined(__NetBSD__)
  closefrom(5);
  return;
#endif
  struct rlimit limit;
  if (getrlimit(RLIMIT_NOFILE, &limit) < 0) _exit(125);
  for (rlim_t fd = 5; fd < limit.rlim_cur; ++fd) close((int)fd);
}

static void child_error(int fd) {
  int error = errno;
  while (write(fd, &error, sizeof error) < 0 && errno == EINTR) {}
  _exit(127);
}

#ifdef __APPLE__
/* What a process group has besides zombies: a live member, or only members that
 * are exiting. PGRP_UNKNOWN is for a sysctl or allocation failure. */
enum pgrp_members { PGRP_UNKNOWN = -1, PGRP_NONE, PGRP_EXITING, PGRP_LIVE };

static enum pgrp_members pgrp_members(pid_t pgid) {
  int mib[4] = {CTL_KERN, KERN_PROC, KERN_PROC_PGRP, pgid};
  for (int attempt = 0; attempt < 4; ++attempt) {
    size_t len = 0;
    if (sysctl(mib, 4, NULL, &len, NULL, 0) < 0) return PGRP_UNKNOWN;
    if (len == 0) return PGRP_NONE;
    size_t cap = len + 4 * sizeof(struct kinfo_proc);
    struct kinfo_proc *procs = malloc(cap);
    if (!procs) return PGRP_UNKNOWN;
    size_t got = cap;
    if (sysctl(mib, 4, procs, &got, NULL, 0) < 0) {
      int err = errno;
      free(procs);
      if (err == ENOMEM) continue;
      return PGRP_UNKNOWN;
    }
    size_t count = got / sizeof(struct kinfo_proc);
    enum pgrp_members members = PGRP_NONE;
    for (size_t i = 0; i < count && members != PGRP_LIVE; ++i) {
      if (procs[i].kp_proc.p_stat == SZOMB) continue;
      members = procs[i].kp_proc.p_flag & P_WEXIT ? PGRP_EXITING : PGRP_LIVE;
    }
    free(procs);
    return members;
  }
  return PGRP_UNKNOWN;
}
#endif

static int kill_group(pid_t pgid, int sig) {
  if (kill(-pgid, sig) == 0 || errno == ESRCH) return 0;
#ifdef __APPLE__
  /* XNU killpg1 returns EPERM instead of ESRCH when a process group has only
   * zombies, and also when its last members are exiting and aren't zombies yet.
   * Zombies alone are success. Give members that are exiting about a second to
   * finish. A live member, or a group that can't be read, keeps EPERM at once. */
  for (int attempt = 0; errno == EPERM; ++attempt) {
    enum pgrp_members members = pgrp_members(pgid);
    if (members == PGRP_NONE) return 0;
    if (members != PGRP_EXITING || attempt == 200) {
      errno = EPERM;
      break;
    }
    struct timespec pause = {0, 5000000};
    nanosleep(&pause, NULL);
    if (kill(-pgid, sig) == 0 || errno == ESRCH) return 0;
  }
#endif
  return -1;
}

/* Only the monitor owns the leaf. Its child joins by writing 0 (self) before
 * exec. The monitor stays outside so it can finish cleanup after owner EOF. */
#ifdef __linux__
static int group_root = -1, group_procs = -1, group_kill = -1, group_events = -1;
static int group_dir = -1;
static char group_name[48];

static int write_setting(int fd, char value) {
  ssize_t n;
  do { n = pwrite(fd, &value, 1, 0); } while (n < 0 && errno == EINTR);
  if (n == 1) return 0;
  if (n == 0) errno = EIO;
  return -1;
}

/* Walk only empty directories beneath the scope after populated becomes zero.
 * Nested monitors may have been killed before removing their own directories. */
static int remove_subgroups(int fd) {
  int copy = openat(fd, ".", O_RDONLY | O_DIRECTORY | O_CLOEXEC);
  if (copy < 0) return -1;
  DIR *dir = fdopendir(copy);
  if (!dir) { int error = errno; close(copy); errno = error; return -1; }
  int error = 0;
  for (;;) {
    errno = 0;
    struct dirent *entry = readdir(dir);
    if (!entry) { error = errno; break; }
    if (entry->d_type != DT_DIR || !strcmp(entry->d_name, ".") ||
        !strcmp(entry->d_name, "..")) continue;
    int child = openat(fd, entry->d_name, O_DIRECTORY | O_RDONLY | O_CLOEXEC | O_NOFOLLOW);
    if (child < 0) { error = errno; break; }
    if (remove_subgroups(child) < 0 || unlinkat(fd, entry->d_name, AT_REMOVEDIR) < 0)
      error = errno;
    close(child);
    if (error) break;
  }
  closedir(dir);
  if (error) { errno = error; return -1; }
  return 0;
}

static int prepare_cgroup(const char *root, int delegated) {
  group_root = open(root, O_RDONLY | O_DIRECTORY | O_CLOEXEC);
  if (group_root < 0) return -1;
  struct statfs fs;
  if (fstatfs(group_root, &fs) < 0) return -1;
  if (fs.f_type != CGROUP2_SUPER_MAGIC) { errno = ENODEV; return -1; }
  snprintf(group_name, sizeof group_name, "gxexec-%ld", (long)getpid());
  if (mkdirat(group_root, group_name, 0755) < 0) return -1;
  group_dir = openat(group_root, group_name, O_RDONLY | O_DIRECTORY | O_NOFOLLOW | O_CLOEXEC);
  if (group_dir < 0) goto failed;
  if (delegated) {
    if (mkdirat(group_dir, "runtime", 0755) < 0 ||
        mkdirat(group_dir, "executions", 0755) < 0) goto failed;
  } else {
    int limit = openat(group_dir, "cgroup.max.descendants", O_WRONLY | O_CLOEXEC);
    if (limit < 0 || write_setting(limit, '0') < 0) goto failed;
    close(limit);
  }
  group_procs = openat(group_dir, delegated ? "runtime/cgroup.procs" : "cgroup.procs", O_WRONLY | O_CLOEXEC);
  if (group_procs < 0) goto failed;
  group_events = openat(group_dir, "cgroup.events", O_RDONLY | O_CLOEXEC);
  if (group_events < 0) goto failed;
  group_kill = openat(group_dir, "cgroup.kill", O_WRONLY | O_CLOEXEC);
  if (group_kill >= 0) return 0;
failed: {
  int error = errno;
  if (delegated && group_dir >= 0) remove_subgroups(group_dir);
  unlinkat(group_root, group_name, AT_REMOVEDIR);
  errno = error;
  return -1;
  }
}

static int join_cgroup(void) {
  return group_procs < 0 ? 0 : write_setting(group_procs, '0');
}

static int kill_cgroup(void) {
  return group_kill < 0 ? 0 : write_setting(group_kill, '1');
}

static int remove_cgroup(void) {
  if (group_kill < 0) return 0;
  if (kill_cgroup() < 0) return -1;
  struct pollfd event = {group_events, POLLPRI, 0};
  for (;;) {
    char data[512];
    ssize_t n = pread(group_events, data, sizeof data - 1, 0);
    if (n < 0 && errno == EINTR) continue;
    if (n < 0) return -1;
    data[n] = 0;
    if (strstr(data, "populated 0\n")) break;
    if (!strstr(data, "populated 1\n")) { errno = EIO; return -1; }
    if (poll(&event, 1, -1) < 0 && errno != EINTR) return -1;
  }
  if (unlinkat(group_root, group_name, AT_REMOVEDIR) == 0) return 0;
  if (errno != EBUSY && errno != ENOTEMPTY) return -1;
  if (remove_subgroups(group_dir) < 0) return -1;
  return unlinkat(group_root, group_name, AT_REMOVEDIR);
}
#else
static int prepare_cgroup(const char *root, int delegated) {
  (void)root; (void)delegated; errno = ENOTSUP; return -1;
}
static int join_cgroup(void) { return 0; }
static int kill_cgroup(void) { return 0; }
static int remove_cgroup(void) { return 0; }
#endif

#ifdef __linux__
/* Only this monitor creates and removes the container. The attach client owns
 * the terminal and output pipes; its PID is never used as a container handle. */
struct container {
  char *engine;
  char **environment;
  char id[66];
  FILE *diagnostic;
};

static void exec_engine(struct container *job, char **args) {
  size_t count = 0;
  while (args[count]) ++count;
  char **local = calloc(count + 2, sizeof *local);
  if (!local) _exit(125);
  local[0] = job->engine;
  local[1] = "--remote=false";
  memcpy(local + 2, args + 1, count * sizeof *args);
  execve(job->engine, local, job->environment);
  _exit(127);
}

static int engine_command(struct container *job, char **args, char *output, size_t size) {
  int channel[2];
  if (pipe(channel) < 0) return -1;
  rewind(job->diagnostic);
  if (ftruncate(fileno(job->diagnostic), 0) < 0) {
    close(channel[0]); close(channel[1]); return -1;
  }
  pid_t child = fork();
  if (child == 0) {
    int null = open("/dev/null", O_RDONLY);
    if (null < 0 || dup2(null, 0) < 0 || dup2(channel[1], 1) < 0 ||
        dup2(fileno(job->diagnostic), 2) < 0) _exit(125);
    close(3); close(4); close_extra();
    exec_engine(job, args);
  }
  close(channel[1]);
  size_t used = 0;
  if (child > 0) {
    char buf[256];
    ssize_t n;
    while ((n = read(channel[0], buf, sizeof buf)) != 0) {
      if (n < 0) { if (errno == EINTR) continue; break; }
      if (used + 1 < size) {
        size_t take = (size_t)n < size - used - 1 ? (size_t)n : size - used - 1;
        memcpy(output + used, buf, take);
        used += take;
      }
    }
  }
  close(channel[0]);
  if (size) output[used] = 0;
  int status;
  if (child < 0) return -1;
  while (waitpid(child, &status, 0) < 0) if (errno != EINTR) return -1;
  return WIFEXITED(status) ? WEXITSTATUS(status) : -1;
}

static int engine_error(struct container *job) {
  char message[2048];
  ssize_t n = pread(fileno(job->diagnostic), message, sizeof message, 0);
  if (n > 0) {
    send_text(5, message, (size_t)n);
  } else send_event(3, EIO);
  return 125;
}

static int container_state(struct container *job, int *code) {
  char output[160], started[64], state[20];
  char *args[] = {job->engine, "container", "inspect", "--format",
                  "{{.State.Status}} {{.State.ExitCode}} {{.State.StartedAt}}", job->id, NULL};
  if (engine_command(job, args, output, sizeof output) ||
      sscanf(output, "%19s %d %63s", state, code, started) != 3) return -1;
  if (!strncmp(started, "0001-", 5)) return 0;
  if (!strcmp(state, "exited") || !strcmp(state, "stopped")) return 2;
  return 1;
}

static int remove_container(struct container *job) {
  char *remove[] = {job->engine, "rm", "--force", "--ignore", "--volumes", "--time=0", job->id, NULL};
  char *exists[] = {job->engine, "container", "exists", job->id, NULL};
  return engine_command(job, remove, NULL, 0) == 0 && engine_command(job, exists, NULL, 0) == 1;
}

static int owner_gone(void) {
  struct pollfd owner = {3, POLLIN, 0};
  return poll(&owner, 1, 0) > 0 && owner.revents;
}

static int monitor_container(char *engine, char **environment, int terminal,
                             long grace, int wake[2], int inspect) {
  struct container job = {.engine = engine, .environment = environment};
  /* The trusted launcher supplies create flags through the private startup pipe.
   * The monitor itself always starts with an empty environment. */
  char **create = read_environment();
  if (!create || !(job.diagnostic = tmpfile())) { send_event(3, errno); return 125; }
  if (!create[0] || !create[1] || strcmp(create[1], "create")) {
    send_event(3, EINVAL); return 125;
  }
  if (owner_gone()) return 0;
  if (engine_command(&job, create, job.id, sizeof job.id)) return engine_error(&job);
  job.id[strcspn(job.id, "\r\n")] = 0;
  if (strlen(job.id) != 64 || strspn(job.id, "0123456789abcdef") != 64)
    return engine_error(&job);
  if (owner_gone()) return remove_container(&job) ? 0 : 125;
  pid_t attached = fork();
  if (attached == 0) {
    close(3); close(4); close_extra();
    signal(SIGCHLD, SIG_DFL); signal(SIGPIPE, SIG_DFL);
    if (setsid() < 0 || (terminal && ioctl(0, TIOCSCTTY, 0) < 0)) _exit(125);
    char *args[] = {engine, "start", "--attach", "--interactive", "--detach-keys=", job.id, NULL};
    exec_engine(&job, args);
  }
  /* Release all payload IO in the monitor while keeping descriptors 0..2
   * occupied for subsequent engine commands. */
  int null = open("/dev/null", O_RDWR);
  if (null >= 0) {
    for (int fd = 0; fd < 3; ++fd) dup2(null, fd);
    close(null);
  }
  int ready = 0, failed = attached < 0, stopped = 0, code = 125;
  while (!failed) {
    int status;
    pid_t ended = waitpid(attached, &status, WNOHANG);
    if (ended < 0 && errno == EINTR) continue;
    if (ended < 0) { failed = 1; break; }
    if (!ready || ended) {
      int state = container_state(&job, &code);
      if (state < 0 || (ended && state != 2)) { failed = 1; break; }
      if (state && !ready) {
        /* Keep the ID inspectable even when the payload has already exited. */
        char ack;
        if (send_text(6, job.id, 64) < 0 ||
            (inspect && (read_exact(3, &ack, 1) < 0 || ack != 1)) ||
            send_event(1, (int)attached) < 0) {
          failed = 1; break;
        }
        ready = 1;
      }
      if (ended) break;
    }
    struct pollfd fds[] = {{stopped ? -1 : 3, POLLIN, 0}, {wake[0], POLLIN, 0}};
    int result = poll(fds, 2, ready ? -1 : 25);
    if (result < 0) { if (errno == EINTR) continue; failed = 1; break; }
    if (fds[1].revents) {
      char bytes[64];
      while (read(wake[0], bytes, sizeof bytes) > 0) {}
    }
    if (fds[0].revents) {
      int32_t cmd[2];
      if (read_exact(3, cmd, sizeof cmd) < 0 || cmd[0] == 3) {
        /* start --attach may still be racing with us. Removing the ID also
         * prevents a pending start from launching it after the owner is gone. */
        if (!ready) { failed = 1; break; }
        char seconds[24];
        snprintf(seconds, sizeof seconds, "%ld", grace / 1000 + (grace % 1000 != 0));
        char *args[] = {engine, "stop", "--time", seconds, job.id, NULL};
        stopped = 1;
        if (engine_command(&job, args, NULL, 0)) { failed = 1; break; }
      } else if ((cmd[0] == 1 || cmd[0] == 2) && cmd[1] > 0 && cmd[1] < NSIG) {
        char signo[24];
        snprintf(signo, sizeof signo, "%d", cmd[1]);
        char *args[] = {engine, "kill", "--signal", signo, job.id, NULL};
        if (engine_command(&job, args, NULL, 0) && container_state(&job, &code) != 2)
          failed = 1;
      } else failed = 1;
    }
  }
  char cause[2048];
  ssize_t cause_len = failed ? pread(fileno(job.diagnostic), cause, sizeof cause, 0) : 0;
  int removed = remove_container(&job);
  if (attached > 0) {
    /* Signal only an unreaped, still-owned child. */
    int status;
    pid_t live;
    do { live = waitpid(attached, &status, WNOHANG); } while (live < 0 && errno == EINTR);
    if (live == 0) {
      kill(attached, SIGKILL);
      while (waitpid(attached, NULL, 0) < 0 && errno == EINTR) {}
    }
  }
  if (!removed) return engine_error(&job);
  if (failed) {
    if (cause_len > 0) send_text(5, cause, (size_t)cause_len);
    else send_event(3, EIO);
    return 125;
  }
  send_event(2, code);
  return 0;
}
#endif

int main(int argc, char **argv) {
  /* Version 2 inserts the delegated cgroup root before the executable. */
  if (argc < 7) return 125;
  int delegated = !strcmp(argv[1], "3");
  int inspect = !strcmp(argv[1], "5");
  int container = inspect || !strcmp(argv[1], "4");
  int grouped = delegated || !strcmp(argv[1], "2");
  if (grouped ? argc < 8 : (!container && strcmp(argv[1], "1") != 0)) return 125;
  char **program = &argv[grouped ? 6 : 5];
  int terminal = !strcmp(argv[2], "pty");
  char *end;
  long grace = strtol(argv[3], &end, 10);
  if (*end || grace < 0 || grace > 2147483647L) return 125;
  close_extra();
  signal(SIGPIPE, SIG_IGN);
  char **environment = read_environment();
  if (!environment) { send_event(3, errno); return 125; }
  int wake[2], error_pipe[2];
  if (pipe(wake) < 0) { send_event(3, errno); return 125; }
  if (pipe(error_pipe) < 0) { send_event(3, errno); return 125; }
  fcntl(error_pipe[1], F_SETFD, FD_CLOEXEC);
  fcntl(wake[0], F_SETFL, O_NONBLOCK);
  fcntl(wake[1], F_SETFL, O_NONBLOCK);
  wake_fd = wake[1];
  struct sigaction action;
  memset(&action, 0, sizeof action);
  action.sa_handler = wake_child;
  sigemptyset(&action.sa_mask);
  sigaction(SIGCHLD, &action, NULL);

  if (container) {
#ifdef __linux__
    return monitor_container(program[0], environment, terminal, grace, wake, inspect);
#else
    send_event(3, ENOTSUP); return 125;
#endif
  }

  if (grouped && prepare_cgroup(argv[5], delegated) < 0) { send_event(3, errno); return 125; }
  pid_t child = fork();
  if (child < 0) {
    int error = errno;
    remove_cgroup();
    send_event(3, error);
    return 125;
  }
  if (child == 0) {
    close(3); close(4); close(wake[0]); close(wake[1]); close(error_pipe[0]);
    signal(SIGCHLD, SIG_DFL);
    signal(SIGPIPE, SIG_DFL);
    if (join_cgroup() < 0) child_error(error_pipe[1]);
    if (setsid() < 0) child_error(error_pipe[1]);
    if (terminal && ioctl(0, TIOCSCTTY, 0) < 0) child_error(error_pipe[1]);
    if (chdir(argv[4]) < 0) child_error(error_pipe[1]);
    execve(program[0], program + 1, environment);
    child_error(error_pipe[1]);
  }
  for (char **entry = environment; *entry; ++entry) free(*entry);
  free(environment);
  close(error_pipe[1]);
  close(0); close(1); close(2);
  int error = 0;
  ssize_t n;
  do { n = read(error_pipe[0], &error, sizeof error); } while (n < 0 && errno == EINTR);
  close(error_pipe[0]);
  if (n != 0) {
    if (n < 0) error = errno;
    kill(child, SIGKILL);
    while (waitpid(child, NULL, 0) < 0 && errno == EINTR) {}
    if (remove_cgroup() < 0) error = errno;
    send_event(3, error);
    return 125;
  }

  int stopping = 0, killed = 0, owner = 1;
  int64_t deadline = 0;
  if (delegated && send_event(4, (int)getpid()) < 0) owner = 0;
  if (send_event(1, (int)child) < 0) owner = 0;
  int32_t command[2];
  size_t have = 0;
  for (;;) {
    siginfo_t info;
    memset(&info, 0, sizeof info);
    if (waitid(P_PID, (id_t)child, &info, WEXITED | WNOHANG | WNOWAIT) < 0) {
      error = errno;
      if (error == EINTR) continue;
      break;
    }
    if (info.si_pid) {
      /* Keep the leader unreaped while signaling: its PID cannot be reused.
       * No delayed signal is ever sent after waitpid releases that identity.
       */
      if (kill_group(child, SIGKILL) < 0) { error = errno; break; }
      int status;
      do { n = waitpid(child, &status, 0); } while (n < 0 && errno == EINTR);
      if (n < 0) { error = errno; break; }
      if (remove_cgroup() < 0) { send_event(3, errno); return 125; }
      send_event(2, WIFEXITED(status) ? WEXITSTATUS(status) : -WTERMSIG(status));
      return 0;
    }
    if (!owner && !stopping) {
      stopping = 1;
      deadline = milliseconds() + grace;
      if (kill_group(child, SIGTERM) < 0) { error = errno; break; }
      /* A stopped job must be allowed to handle TERM. */
      kill(-child, SIGCONT);
    }
    int timeout = -1;
    if (stopping && !killed) {
      int64_t left = deadline - milliseconds();
      if (left <= 0) {
        if (kill_group(child, SIGKILL) < 0) { error = errno; break; }
        if (kill_cgroup() < 0) { error = errno; break; }
        killed = 1;
      } else timeout = (int)left;
    }
    struct pollfd fds[2] = {{owner ? 3 : -1, POLLIN, 0}, {wake[0], POLLIN, 0}};
    int ready = poll(fds, 2, timeout);
    if (ready < 0) { if (errno == EINTR) continue; error = errno; break; }
    if (fds[1].revents & POLLIN) {
      unsigned char bytes[64];
      while (read(wake[0], bytes, sizeof bytes) > 0) {}
    }
    if (fds[0].revents & (POLLIN | POLLHUP | POLLERR)) {
      n = read(3, (char *)command + have, sizeof command - have);
      if (n < 0 && errno == EINTR) continue;
      if (n <= 0) { owner = 0; continue; }
      have += (size_t)n;
      if (have == sizeof command) {
        have = 0;
        if (command[0] == 3) { owner = 0; continue; }
        if (command[0] != 1 && command[0] != 2) { error = EINVAL; break; }
        if (command[0] == 1) {
          if (kill(child, command[1]) < 0 && errno != ESRCH) {
            error = errno; break;
          }
        } else if (kill_group(child, command[1]) < 0) {
          error = errno; break;
        }
      }
    }
  }
  /* A monitor/control error is terminal for this incarnation. */
  kill(-child, SIGKILL);
  kill(child, SIGKILL);
  while (waitpid(child, NULL, 0) < 0 && errno == EINTR) {}
  if (remove_cgroup() < 0) error = errno;
  send_event(3, error);
  return 125;
}
