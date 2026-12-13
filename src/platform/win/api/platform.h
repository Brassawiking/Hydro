struct PlatformApiContext {
  HINSTANCE instance;
  HWND backgroundHandle;
  HWND sessionHandle;
  HDEVNOTIFY notification;
  NOTIFYICONDATA nid;
};

void Win_init(PlatformApi *api) {
  Debug_checkpoint();
  Log_info();
  api->context = Memory_request(sizeof(PlatformApiContext));

  SetThreadPriority(GetCurrentThread(), THREAD_PRIORITY_BELOW_NORMAL);

  HINSTANCE instance = GetModuleHandle(NULL);
  HICON appIcon = LoadIconA(instance, MAKEINTRESOURCEA(IDI_APP_ICON));

  Win_InitMessageHandlers(instance, appIcon);
  CoInitializeEx(NULL, COINIT_APARTMENTTHREADED); // Läs på om hur COM funkar

  HWND backgroundHandle = CreateWindowEx(
    0,
    "ProjectHydro_Background",
    "Project Hydro tray icon",
    0,
    0, 
    0,
    0, 
    0,
    NULL, 
    NULL, 
    instance,
    NULL
  );

  if (!backgroundHandle) {
    Log_error("Handle failed: %lu\n", GetLastError());
  }

  // Storage volume listener
  DEV_BROADCAST_VOLUME volumeFilter = {0};
  volumeFilter.dbcv_size = sizeof(DEV_BROADCAST_VOLUME);
  volumeFilter.dbcv_devicetype = DBT_DEVTYP_VOLUME;

  HDEVNOTIFY notification = RegisterDeviceNotificationA(
    backgroundHandle,
    &volumeFilter,
    DEVICE_NOTIFY_WINDOW_HANDLE
  );

  NOTIFYICONDATA nid = {0};
  nid.cbSize = sizeof(NOTIFYICONDATA);
  nid.hWnd = backgroundHandle;
  nid.uID = 1;
  nid.uFlags = NIF_ICON | NIF_TIP | NIF_SHOWTIP | NIF_MESSAGE;
  nid.uCallbackMessage = WM_APP + 1;
  nid.hIcon = appIcon;
  strcpy_s(nid.szTip, sizeof(nid.szTip), "Project Hydro");
  Shell_NotifyIcon(NIM_ADD, &nid);

  nid.uVersion = NOTIFYICON_VERSION_4; // Automatic context events
  Shell_NotifyIcon(NIM_SETVERSION, &nid);

  api->context->instance = instance;
  api->context->backgroundHandle = backgroundHandle;
  api->context->notification = notification;
  api->context->nid = nid;
}

s32 Win_update(PlatformApi *api) {
  Debug_checkpoint();
  MSG msg;
  while(PeekMessage(&msg, NULL, 0, 0, PM_REMOVE)) {
    if (msg.message == WM_QUIT) {
      return 0;
    }

    TranslateMessage(&msg);
    DispatchMessage(&msg);
  }

  return 1;
}

void Win_startSession(PlatformApi *api, u32 width, u32 height) {
  Log_info();
  Debug_checkpoint();

  // TODO: Utvärdera om detta ens gör nån märkbar skillnad
  SetThreadPriority(GetCurrentThread(), THREAD_PRIORITY_ABOVE_NORMAL);

  RECT rect = { 0, 0, width, height };
  AdjustWindowRect(&rect, WS_OVERLAPPEDWINDOW, FALSE);
  u32 windowWidth = rect.right - rect.left;
  u32 windowHeight = rect.bottom - rect.top;

  HWND sessionHandle = CreateWindowEx(
    0,
    "ProjectHydro_Session",
    "Project Hydro",
    WS_OVERLAPPEDWINDOW,
    (GetSystemMetrics(SM_CXSCREEN) - windowWidth) / 2, 
    (GetSystemMetrics(SM_CYSCREEN) - windowHeight) / 2,
    windowWidth, 
    windowHeight,
    NULL, 
    NULL, 
    api->context->instance,
    NULL
  );

  ShowWindow(sessionHandle, SW_SHOW);

  if (Win_createGraphicsApiContext(&api->graphics, sessionHandle, width, height) < 0) {
    // TODO: error handling
  }

  if (Win_createInputApiContext(&api->input) < 0) {
    // TODO: error handling
  }

  api->context->sessionHandle = sessionHandle;
}

void Win_stopSession(PlatformApi *api) {
  Debug_checkpoint();
  Log_info();

  SetThreadPriority(GetCurrentThread(), THREAD_PRIORITY_BELOW_NORMAL);

  api->context->sessionHandle = NULL;
}

void Win_destroy(PlatformApi *api) {
  Debug_checkpoint();
  Log_info();

  CoUninitialize();
  UnregisterDeviceNotification(api->context->notification);
  Shell_NotifyIcon(NIM_DELETE, &api->context->nid);

  Win_destroyGraphicsApiContext(&api->graphics);
  Win_destroyInputApiContext(&api->input);

  Memory_release(api->context);
  api->context = NULL;
}

PlatformApi Win_createPlatformApi() {
  return (PlatformApi) {
    .graphics = Win_createGraphicsApi(),
    .input = Win_createInputApi(),
    .storage = Win_createStorageApi(),

    .init = Win_init,
    .update = Win_update,
    .startSession = Win_startSession,
    .stopSession = Win_stopSession,
    .destroy = Win_destroy
  };
}