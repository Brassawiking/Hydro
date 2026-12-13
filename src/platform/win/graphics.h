struct GraphicsApiContext {
  HWND handle;
  HDC hdc;
  u32 width;
  u32 height;

  HGLRC glrc;
};

void Win_drawRectangle(
  GraphicsApi *api, 
  s32 x0, 
  s32 y0, 
  s32 x1, 
  s32 y1, 
  s32 x2, 
  s32 y2, 
  s32 x3, 
  s32 y3, 
  u8 r, 
  u8 g, 
  u8 b, 
  u8 a
) {
  glColor4ub(r, g, b, a);

  glBegin(GL_QUADS);
    glVertex2i(x0, y0);
    glVertex2i(x1, y1);
    glVertex2i(x2, y2);
    glVertex2i(x3, y3);
  glEnd();
}

void Win_renderScreen(GraphicsApi *api) { // TODO: Döp om till att bli mer korrekt
  SwapBuffers(api->context->hdc);
  //BitBlt(api->context->hdc, 0, 0, api->context->width, api->context->height, api->context->memDC, 0, 0, SRCCOPY);
}

void Win_swapBuffer(GraphicsApi *api) { // TODO: Döp om till att bli mer korrekt
  DwmFlush();
  //SwapBuffers(api->context->hdc);
}

void Win_drawDebugText(GraphicsApi *api, s32 x, s32 y, const char* fmt, ...) {
  HDC hdc = api->context->hdc;
  char textBuffer[256];

  va_list args;
  va_start(args, fmt);
  vsnprintf(textBuffer, sizeof(textBuffer), fmt, args);
  va_end(args);

  SetTextColor(hdc, RGB(255, 255, 255));
  SetBkMode(hdc, TRANSPARENT);
  TextOutA(hdc, x, y, textBuffer, (int)strlen(textBuffer));
}

GraphicsApi Win_createGraphicsApi() {
  return (GraphicsApi) {
    .drawRectangle = Win_drawRectangle,
    .renderScreen = Win_renderScreen,
    .swapBuffer = Win_swapBuffer,
    .drawDebugText = Win_drawDebugText
  };
}

s32 Win_createGraphicsApiContext(GraphicsApi *api, HWND handle, u32 width, u32 height) {
  Log_info();
  HDC hdc = GetDC(handle);

  PIXELFORMATDESCRIPTOR pfd = {0};
  pfd.nSize = sizeof(pfd);
  pfd.nVersion = 1;
  pfd.dwFlags = PFD_DRAW_TO_WINDOW | PFD_SUPPORT_OPENGL | PFD_DOUBLEBUFFER;
  pfd.iPixelType = PFD_TYPE_RGBA;
  pfd.cColorBits = 32;
  pfd.cDepthBits = 24;
  pfd.iLayerType = PFD_MAIN_PLANE;

  int pixelFormat = ChoosePixelFormat(hdc, &pfd);
  SetPixelFormat(hdc, pixelFormat, &pfd);
  HGLRC glrc = wglCreateContext(hdc);
  wglMakeCurrent(hdc, glrc);

  glViewport(0, 0, width, height);

  glMatrixMode(GL_PROJECTION);
  glLoadIdentity();
  glOrtho(0, width, height, 0, -1, 1);

  glMatrixMode(GL_MODELVIEW);
  glLoadIdentity();

  glEnable(GL_BLEND);
  glBlendFunc(GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA);

  GraphicsApiContext *context = Memory_request(sizeof(GraphicsApiContext));
  context->handle = handle;
  context->hdc = hdc;
  context->width = width;
  context->height = height;

  context->glrc = glrc;

  api->context = context;
  return 0;
}

void Win_destroyGraphicsApiContext(GraphicsApi *api) {
  Log_info();

  ReleaseDC(api->context->handle, api->context->hdc);

  // TODO: Städa upp opengl och relaterat

  Memory_release(api->context);
  api->context = NULL;
}
