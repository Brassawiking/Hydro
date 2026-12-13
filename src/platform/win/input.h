typedef u32 (WINAPI *XInputGetStateFn)(u32 dwUserIndex, XINPUT_STATE *pState);

struct InputApiContext {
  XInputGetStateFn _XInputGetState;
};

u32 keys[256] = {0};

void Win_readGamepads(XInputGetStateFn _XInputGetState) {
  XINPUT_STATE state = {0};
  if (_XInputGetState(0, &state) == ERROR_SUCCESS) {
    u16 buttons = state.Gamepad.wButtons;

    keys[VK_UP] = !!(buttons & XINPUT_GAMEPAD_DPAD_UP);
    keys[VK_DOWN] = !!(buttons & XINPUT_GAMEPAD_DPAD_DOWN);
    keys[VK_LEFT] = !!(buttons & XINPUT_GAMEPAD_DPAD_LEFT);
    keys[VK_RIGHT] = !!(buttons & XINPUT_GAMEPAD_DPAD_RIGHT);

    keys['S'] = !!(buttons & XINPUT_GAMEPAD_A);
    keys['D'] = !!(buttons & XINPUT_GAMEPAD_B);
    keys['A'] = !!(buttons & XINPUT_GAMEPAD_X);
    keys['W'] = !!(buttons & XINPUT_GAMEPAD_Y);

    keys['Q'] = !!(buttons & XINPUT_GAMEPAD_LEFT_SHOULDER);
    keys['E'] = !!(buttons & XINPUT_GAMEPAD_RIGHT_SHOULDER);

    keys[VK_RETURN] = !!(buttons & XINPUT_GAMEPAD_START);
    keys[VK_ESCAPE] = !!(buttons & XINPUT_GAMEPAD_BACK);
  }
}

GamepadState Win_readJoy0(InputApi *api) {
  Win_readGamepads(api->context->_XInputGetState);

  return (GamepadState) {
    .left = keys[VK_LEFT],
    .down = keys[VK_DOWN],
    .right = keys[VK_RIGHT],
    .up = keys[VK_UP],
    
    .help = keys['W'],
    .go = keys['A'],
    .no = keys['D'],
    .yes = keys['S'],

    .after = keys['E'],
    .before = keys['Q'],
    
    .stop = keys[VK_SPACE],
    .play = keys[VK_RETURN]
  };
}

InputApi Win_createInputApi() {
  return (InputApi) {
    .readJoy0 = Win_readJoy0
  };
}

s32 Win_createInputApiContext(InputApi *api) {
  HMODULE xInputDll = LoadLibraryA("xinput1_4.dll");
  if (!xInputDll) {
    xInputDll = LoadLibraryA("xinput1_3.dll");
  }
  if (!xInputDll) {
    return -1;
  }

  XInputGetStateFn _XInputGetState = (XInputGetStateFn)GetProcAddress(xInputDll, "XInputGetState");

  InputApiContext *context = Memory_request(sizeof(InputApiContext));
  context->_XInputGetState = _XInputGetState;
  
  api->context = context;
  return 0;
}

void Win_destroyInputApiContext(InputApi *api) {
  Log_info();

  Memory_release(api->context);
  api->context = NULL;
}


