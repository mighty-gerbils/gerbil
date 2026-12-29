// Windows has no usable symbolic links, so gxi.exe, gxc.exe and the other tools are copies
// of this small program. It runs the gerbil.exe next to it with the same command line;
// gerbil takes the tool to run from the first word.
#include <windows.h>
#include <stdio.h>
#include <stdlib.h>
#include <wchar.h>

#define MAX_PATH_LENGTH 32768

// gerbil gets a console interrupt itself; wait for it to finish
static BOOL WINAPI ignore_interrupt(DWORD event) {
  return event == CTRL_C_EVENT || event == CTRL_BREAK_EVENT;
}

static int fail(const char *what) {
  fprintf(stderr, "%s failed: Windows error %lu\n", what, GetLastError());
  return 127;
}

int main(void) {
  static wchar_t program[MAX_PATH_LENGTH + 16];
  DWORD length = GetModuleFileNameW(NULL, program, MAX_PATH_LENGTH);
  if (length == 0 || length == MAX_PATH_LENGTH) {
    return fail("GetModuleFileName");
  }
  wchar_t *name = wcsrchr(program, L'\\');
  wcscpy(name ? name + 1 : program, L"gerbil.exe");

  // CreateProcess may write to the command line
  wchar_t *command = _wcsdup(GetCommandLineW());
  if (!command) {
    return fail("_wcsdup");
  }

  // gerbil ends when this program is killed, but the processes that it starts do not
  HANDLE job = CreateJobObjectW(NULL, NULL);
  JOBOBJECT_EXTENDED_LIMIT_INFORMATION limits = {0};
  limits.BasicLimitInformation.LimitFlags =
    JOB_OBJECT_LIMIT_KILL_ON_JOB_CLOSE | JOB_OBJECT_LIMIT_SILENT_BREAKAWAY_OK;
  if (job) {
    SetInformationJobObject(job, JobObjectExtendedLimitInformation, &limits, sizeof limits);
  }

  SetConsoleCtrlHandler(ignore_interrupt, TRUE);

  STARTUPINFOW startup;
  PROCESS_INFORMATION process;
  GetStartupInfoW(&startup);
  if (!CreateProcessW(program, command, NULL, NULL, TRUE, CREATE_SUSPENDED,
                      NULL, NULL, &startup, &process)) {
    return fail("Starting gerbil.exe");
  }
  if (job) {
    AssignProcessToJobObject(job, process.hProcess);
  }
  ResumeThread(process.hThread);
  WaitForSingleObject(process.hProcess, INFINITE);

  DWORD status;
  if (!GetExitCodeProcess(process.hProcess, &status)) {
    return fail("GetExitCodeProcess");
  }
  return (int)status;
}
