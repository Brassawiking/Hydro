LRESULT CALLBACK Win_BackgroundMessageHandler(
  HWND hwnd, 
  UINT msg,
  WPARAM wParam, 
  LPARAM lParam
) {
  switch (msg) {
    case WM_DESTROY:
      PostQuitMessage(0);
      return 0;
    
    // Tray icon
    case WM_APP + 1:
      if (LOWORD(lParam) == WM_CONTEXTMENU) {
        HMENU menu = CreatePopupMenu();
        AppendMenu(menu, MF_STRING, 1010, "Insert game cartridge");
        AppendMenu(menu, MF_STRING, 1001, "Hello");
        AppendMenu(menu, MF_SEPARATOR, 0, NULL);
        AppendMenu(menu, MF_STRING, 1002, "Quit");

        SetForegroundWindow(hwnd);

        TrackPopupMenu(
          menu,
          TPM_RIGHTBUTTON | TPM_BOTTOMALIGN,
          GET_X_LPARAM(wParam),
          GET_Y_LPARAM(wParam),
          0,
          hwnd,
          NULL
        );

        DestroyMenu(menu);
      }
      break;

    case WM_COMMAND:
      switch (LOWORD(wParam))
      {
        case 1001:
          MessageBox(hwnd, "Hello from tray!", "Project Hydro", MB_OK);
          break;
        case 1002:
          DestroyWindow(hwnd);
          break;
        case 1010: {
          IFileOpenDialog *dialog;
          s32 result;

          COMDLG_FILTERSPEC fileTypes[] = {
            { L"Hydro Cartridge Files", L"*.game;" },
            { L"All Files", L"*.*" }
          };

          result = CoCreateInstance(
            &CLSID_FileOpenDialog,
            NULL,
            CLSCTX_INPROC_SERVER,
            &IID_IFileOpenDialog,
            (void **)&dialog
          );

          if (SUCCEEDED(result)) {
            IFileOpenDialog_SetFileTypes(dialog, ARRAYSIZE(fileTypes), fileTypes);
            IFileOpenDialog_SetFileTypeIndex(dialog, 1);

            result = IFileOpenDialog_Show(dialog, hwnd);

            if (SUCCEEDED(result)) {
              IShellItem *item;

              result = IFileOpenDialog_GetResult(dialog, &item);

              if (SUCCEEDED(result)) {
                PWSTR filePath;

                result = IShellItem_GetDisplayName(
                  item,
                  SIGDN_FILESYSPATH,
                  &filePath
                );

                if (SUCCEEDED(result)) {
                  Log_info("Cartridge selected: %ls", filePath);

                  CoTaskMemFree(filePath);
                }

                IShellItem_Release(item);
              }
            }

            IFileOpenDialog_Release(dialog);
          }

          break;
        }
      }
      break;

    case WM_DEVICECHANGE:
      switch (wParam) {
        case DBT_DEVICEARRIVAL:
        {
          Log_info("device enter");
          DEV_BROADCAST_HDR* hdr = (DEV_BROADCAST_HDR*)lParam;

          if (hdr && hdr->dbch_devicetype == DBT_DEVTYP_VOLUME) {
            DEV_BROADCAST_VOLUME* vol = (DEV_BROADCAST_VOLUME*)lParam;

            DWORD mask = vol->dbcv_unitmask;

            for (u64 i = 0; i < 26; ++i) {
              if (mask & (1 << i)) {
                char driveLetter = 'A' + i;
                char path[] = "A:\\*.game";
                path[0] = driveLetter;

                WIN32_FIND_DATAA findData;
                HANDLE hFind = FindFirstFile(path, &findData);

                if (hFind != INVALID_HANDLE_VALUE) {
                  do {
                    Log_info("%s", findData.cFileName);
                  } while (FindNextFile(hFind, &findData));
                  FindClose(hFind);
                } else {
                  Log_error("Could not list %s: %lu", path, GetLastError());
                }
              }
            }
          }
          break;
        }
        
        case DBT_DEVICEREMOVECOMPLETE:
        {
          Log_info("device removed");
          DEV_BROADCAST_HDR* hdr = (DEV_BROADCAST_HDR*)lParam;

          if (hdr && hdr->dbch_devicetype == DBT_DEVTYP_VOLUME) {
            DEV_BROADCAST_VOLUME* vol = (DEV_BROADCAST_VOLUME*)lParam;

            DWORD mask = vol->dbcv_unitmask;

            for (u64 i = 0; i < 26; ++i) {
              if (mask & (1 << i)) {
                char driveLetter = 'A' + i;
                Log_info("Volume removed: %c:", driveLetter);
              }
            }
          }
          break;
        }
      }
      break;
  }
  return DefWindowProc(hwnd, msg, wParam, lParam);
}

LRESULT CALLBACK Win_SessionMessageHandler(
  HWND hwnd, 
  UINT msg,
  WPARAM wParam, 
  LPARAM lParam
) {
  switch (msg) {
    case WM_DESTROY:
      PostQuitMessage(0);
      return 0;
    
    case WM_SETCURSOR:
      if (LOWORD(lParam) == HTCLIENT) {
        SetCursor(LoadCursor(NULL, IDC_ARROW));
        return 1;
      }
      break;

    case WM_KEYDOWN:
      if (wParam == VK_ESCAPE) {
        DestroyWindow(hwnd);
        return 0;
      }
      keys[wParam] = 1;
      break;

    case WM_KEYUP:
      keys[wParam] = 0;
      break;
  }
  return DefWindowProc(hwnd, msg, wParam, lParam);
}

void Win_InitMessageHandlers(HINSTANCE instance, HICON appIcon) {
  WNDCLASSEX backgroundWindowClass = {0};
  backgroundWindowClass.cbSize = sizeof(WNDCLASSEX);
  backgroundWindowClass.lpfnWndProc = Win_BackgroundMessageHandler;
  backgroundWindowClass.hInstance = instance;
  backgroundWindowClass.lpszClassName = "ProjectHydro_Background";
  backgroundWindowClass.hIcon = appIcon;
  backgroundWindowClass.hIconSm = appIcon;
  RegisterClassEx(&backgroundWindowClass);

  WNDCLASSEX sessionWindowClass = {0};
  sessionWindowClass.cbSize = sizeof(WNDCLASSEX);
  sessionWindowClass.lpfnWndProc = Win_SessionMessageHandler;
  sessionWindowClass.hInstance = instance;
  sessionWindowClass.lpszClassName = "ProjectHydro_Session";
  sessionWindowClass.hIcon = appIcon;
  sessionWindowClass.hIconSm = appIcon;
  RegisterClassEx(&sessionWindowClass);
}
