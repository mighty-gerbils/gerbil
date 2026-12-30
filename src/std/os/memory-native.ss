;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Native available-memory estimates for Darwin and BSD
(import :std/os/error)
(export native-available-memory)

(cond-expand
  (,(compilation-target? C)
   (import :std/ffi)
   (C-include-file "memory-native.h")

   (def-C-lambda native-memory-bytes () int64 "gerbil_available_memory"))
  (,(compilation-target? js)
   (def (native-memory-bytes)
     (let (bytes (:- (##inline-host-expression
                      "new @Flonum@(globalThis.process?.availableMemory?.() ?? globalThis.process?.getBuiltinModule?.('os')?.freemem() ?? -1)")
                     :flonum))
       (if (flnegative? bytes)
         (error "JavaScript doesn't know the available memory here")
         (inexact->exact bytes))))))

;; The C boundary returns bytes or negative errno, never a truncated fixnum.
;; do-syscall64 retries EINTR and preserves OS failures as OSError.
(def (native-available-memory)
  => :integer
  (do-syscall64 (native-memory-bytes)))
