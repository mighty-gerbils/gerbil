;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Linux available-memory fixture tests
(cond-expand
  (linux
   (import :std/test
           :std/error)
   (export memory-test)

   ;; Exercise private parsing without exposing fixture hooks in the public API.
   (module fixture
     (include "memory.ss")
     (export #t))
   (import (only-in fixture linux-available-memory))

   (def v2-files
     [["/proc/meminfo" . "MemTotal: 999999 kB\nMemAvailable:\t8192 kB\n"]
      ["/proc/self/cgroup" . "0::/parent/child\n"]
      ["/proc/self/mountinfo" . "1 0 0:1 / /cg rw - cgroup2 cgroup rw\n"]
      ["/cg/parent/child/memory.max" . "6291456\n"]
      ["/cg/parent/child/memory.current" . "1048576\n"]
      ["/cg/parent/memory.max" . "4194304\n"]
      ["/cg/parent/memory.current" . "1048576\n"]])

   (def (probe (overrides : List := []) (reclaimable? #f))
     => :integer
     (linux-available-memory
      (lambda (path (optional? #f))
        (let (entry (assoc path (append overrides v2-files)))
          (cond
           (entry (cdr entry))
           (optional? #f)
           (else (error "Unexpected fixture read" path)))))
      reclaimable?))

   (def memory-test
     (test-suite "test :std/os/memory"
       (test-case "available, not total; tightest ancestor"
         (check (probe) => 3145728))
       (test-case "unlimited children still respect parents"
         (check (probe [["/cg/parent/child/memory.max" . "max\n"]]) => 3145728))
       (test-case "unlimited hierarchy uses MemAvailable"
         (check (probe [["/cg/parent/child/memory.max" . "max\n"]
                        ["/cg/parent/memory.max" . "max\n"]]) => 8388608))
       (test-case "the page cache counts as used, unless reclaimable"
         (def stats
           [["/cg/parent/child/memory.stat" . "anon 1\nfile 9\n"]
            ["/cg/parent/memory.stat"
             . "anon 1\nfile 900000\ninactive_file 262144\nactive_file 262144\n"]])
         (check (probe stats) => 3145728)
         (check (probe stats #t) => 3670016)
         ;; counters aren't read at the same moment
         (check (probe (cons ["/cg/parent/memory.current" . "4096"] stats) #t) => 4194304)
         (check-exception (probe [] #t) Error?))
       (test-case "usage at or above limit saturates to zero"
         (check (probe [["/cg/parent/memory.current" . "4194304"]]) => 0)
         (check (probe [["/cg/parent/memory.current" . "9999999"]]) => 0))
       (test-case "root v2 has no memory controller files"
         (check (probe [["/proc/self/cgroup" . "0::/\n"]]) => 8388608))
       (test-case "namespace root applies its visible limit"
         (check (probe [["/proc/self/cgroup" . "0::/\n"]
                        ["/cg/memory.max" . "524288"]
                        ["/cg/memory.current" . "262144"]]) => 262144))
       (test-case "namespace root constrains descendants too"
         (check (probe [["/cg/memory.max" . "524288"]
                        ["/cg/memory.current" . "262144"]]) => 262144)
         (check-exception (probe [["/cg/memory.max" . "524288"]]) Error?))
       (test-case "large counters retain exact arithmetic"
         (check (probe [["/proc/meminfo" . "MemAvailable: 1099511627776 kB\n"]
                        ["/cg/parent/memory.max" . "max"]
                        ["/cg/parent/child/memory.max" . "1099511627776"]
                        ["/cg/parent/child/memory.current" . "1"]])
                => 1099511627775))
       (test-case "malformed or unavailable accounting fails"
         (for-each
          (lambda (text)
            (check-exception (probe [["/cg/parent/memory.max" . text]]) IOError?))
          ["" "-1" "1.0" "1/2" "#x100" "+1" "1e9" "MAX"])
         (check-exception (probe [["/proc/meminfo" . "MemTotal: 8192 kB\n"]]) IOError?)
         (check-exception (probe [["/proc/meminfo" . "MemAvailable: 1 MB\n"]]) IOError?)
         (check-exception (probe [["/proc/meminfo" . "MemAvailable: 1 kB\nMemAvailable: 2 kB\n"]]) IOError?)
         (check-exception (probe [["/proc/self/cgroup" . ""]]) IOError?)
         (check-exception (probe [["/proc/self/cgroup" . "malformed"]]) IOError?)
         (check-exception (linux-available-memory (lambda (path) (error "unreadable" path))) Error?))
       (test-case "unsupported paths and subtree mounts fail"
         (for-each
          (lambda (path)
            (check-exception (probe [(cons "/proc/self/cgroup" (string-append "0::" path))]) IOError?))
          ["relative" "/../child" "/./child" "/parent//child" "/child/" "/escaped\\040path"])
         (check-exception
          (probe [["/proc/self/mountinfo" . "1 0 0:1 /parent /cg rw - cgroup2 cgroup rw\n"]]) IOError?))
       (test-case "full mount preferred over subtree alias"
         (check (probe [["/proc/self/mountinfo" . "1 0 0:1 /parent /alias rw - cgroup2 cgroup rw\n2 0 0:1 / /cg rw - cgroup2 cgroup rw\n"]])
                => 3145728))
       (test-case "v1 hierarchical accounting and hybrid precedence"
         (def files
           [["/proc/self/cgroup" . "0::/other\n5:cpu,memory:/child\n"]
            ["/proc/self/mountinfo" . "1 0 0:1 / /cg rw - cgroup cgroup rw,memory\n2 0 0:2 / /v2 rw - cgroup2 cgroup rw\n"]
            ["/cg/child/memory.use_hierarchy" . "1"]
            ["/cg/child/memory.limit_in_bytes" . "6291456"]
            ["/cg/child/memory.usage_in_bytes" . "1048576"]
            ["/cg/memory.use_hierarchy" . "1"]
            ["/cg/memory.limit_in_bytes" . "4194304"]
            ["/cg/memory.usage_in_bytes" . "1048576"]])
         (check (probe files) => 3145728)
         ;; v1 has separate counters for the cgroup without its children
         (check (probe (append [["/cg/child/memory.stat" . "inactive_file 7\n"]
                                ["/cg/memory.stat"
                                 . "inactive_file 7\ntotal_inactive_file 524288\ntotal_active_file 4096\n"]]
                               files)
                       #t)
                => 3674112)
         (check-exception
          (probe (cons ["/cg/memory.use_hierarchy" . "0"] files)) IOError?))))))
