#include <stdint.h>
#include <stdlib.h>
#include <stdio.h>
#include <time.h>
#include <intrin.h>

#define COBJMACROS
#include <windows.h>
#include <windowsx.h>
#include <dwmapi.h>
#include <dbt.h>
#include <shellapi.h>
#include <Xinput.h>
#include <shobjidl.h>
#include <gl/GL.h>

#include "types/á.h"
#include "types/primitives.h"
#include "types/gamepad.h"
#include "types/api.h"

#include "utils/debug.h"
#include "utils/math.h"
#include "utils/memory.h"
#include "utils/log.h"
#include "utils/performance.h"
#include "utils/file.h"

#include "hardware/definitions/power.h"
#include "hardware/definitions/instructions.h"
#include "hardware/definitions/memory-map.h"

#include "hardware/cartridge.h"
#include "hardware/ram.h"
#include "hardware/joy.h"
#include "hardware/vpu.h"
#include "hardware/bus.h"
#include "hardware/cpu.h"

#include "console/hydro.h"

#include "platform/win/string.h"
#include "platform/win/crash.h"
#include "platform/win/resources.h"
#include "platform/win/opengl.h"

#include "platform/win/resources/index.h"

#include "platform/win/api/storage.h"
#include "platform/win/api/input.h"
#include "platform/win/messages.h" // TODO: Denna ligger fel i beroende-grafen
#include "platform/win/api/graphics.h"
#include "platform/win/api/platform.h"

typedef struct {
  string_utf8 romPath;
} Options;

Options parseArguments() {
  Options options = {0};

  s32 argc;
  LPWSTR *argv = CommandLineToArgvW(GetCommandLineW(), &argc);

  if (argc >= 2) {
    options.romPath = Win_convertWideToUtf8(argv[1]);
  }

  return options;
}

void notifyExistingInstance() {
  HWND hwnd = FindWindowA("ProjectHydro_Session", NULL);
  if (hwnd) {
    if (IsIconic(hwnd)) {
      ShowWindow(hwnd, SW_RESTORE);
    }
    SetForegroundWindow(hwnd);
  }
}

void connectConsoleOutput() {
  if (AttachConsole(ATTACH_PARENT_PROCESS)) {
    FILE* fp;
    freopen_s(&fp, "CONOUT$", "w", stdout);
    freopen_s(&fp, "CONOUT$", "w", stderr);
    printf("\n");
  }
}

s32 WINAPI WinMain(
  HINSTANCE instance,
  HINSTANCE prevInstance,
  LPSTR cmdLine,
  s32 showCmd
) {
  SetUnhandledExceptionFilter(Win_crashHandler);
  connectConsoleOutput();

  Options options = parseArguments();
  s32 exitCode = 0;

  HANDLE mutex = CreateMutexA(NULL, 0, "ProjectHydro_SingleInstance");
  if (GetLastError() == ERROR_ALREADY_EXISTS) {
    notifyExistingInstance();
  } else {
    PlatformApi api = Win_createPlatformApi();
    Hydro *hydro = Hydro_unboxAndHookUp(&api);

    if (options.romPath) {
      Hydro_insertCartridge(hydro, options.romPath);
      Memory_release(options.romPath);
    }

    exitCode = Hydro_power(hydro);
  }
  CloseHandle(mutex);

  Memory_debug();
  return exitCode;
}
