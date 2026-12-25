struct GraphicsApiContext {
  HWND handle;
  HDC hdc;
  u32 width;
  u32 height;

  HGLRC glrc;
  u32 texture;
  u32 fbo;
  u32 program;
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

void win_setRenderProjection(u32 width, u32 height) {
  glViewport(0, 0, width, height);

  glMatrixMode(GL_PROJECTION);
  glLoadIdentity();
  glOrtho(0, width, height, 0, -1, 1);

  glMatrixMode(GL_MODELVIEW);
  glLoadIdentity();
}

void Win_renderScreen(GraphicsApi *api) {
  glUseProgram(api->context->program);
  glUniform1i(glGetUniformLocation(api->context->program, "compositeTexture"), 0);

  glBindFramebuffer(GL_FRAMEBUFFER, 0);
  glViewport(0, 0, api->context->width, api->context->height);

  glMatrixMode(GL_PROJECTION);
  glLoadIdentity();
  glOrtho(0, api->context->width, api->context->height, 0, -1, 1);

  glMatrixMode(GL_MODELVIEW);
  glLoadIdentity();
  glTranslatef(200.0f, -200.0f, 0.0f);

  glClearColor(1.0f, 0.0f, 1.0f, 1.0f);
  glClear(GL_COLOR_BUFFER_BIT);

  glColor4f(1, 1, 1, 1);
  glEnable(GL_TEXTURE_2D);
  glBegin(GL_QUADS);
    glTexCoord2f(0, 1);
    glVertex2f(-1, 1);

    glTexCoord2f(1, 1);
    glVertex2f(1, 1);

    glTexCoord2f(1, 0);
    glVertex2f(1, -1);

    glTexCoord2f(0, 0);
    glVertex2f(-1, -1);
  glEnd();
  glDisable(GL_TEXTURE_2D);

  glUseProgram(0);
  glBindFramebuffer(GL_FRAMEBUFFER, api->context->fbo);
  win_setRenderProjection(2048, 2048);
}

void Win_swapBuffer(GraphicsApi *api) {
  DwmFlush();
  SwapBuffers(api->context->hdc);

  // // Temp clear render texture
  // glClearColor(0.0f, 1.0f, 0.0f, 1.0f);
  // glClear(GL_COLOR_BUFFER_BIT);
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

  HGLRC glrc = Win_createOpenGLContext(hdc);
  u32 texture;
  u32 fbo;

  glGenTextures(1, &texture);
  glBindTexture(GL_TEXTURE_2D, texture);
  glTexImage2D(GL_TEXTURE_2D, 0, GL_RGB565, 2048, 2048, 0, GL_RGB, GL_UNSIGNED_SHORT_5_6_5, NULL);
  glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, GL_LINEAR);
  glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, GL_LINEAR);

  glGenFramebuffers(1, &fbo);
  glBindFramebuffer(GL_FRAMEBUFFER, fbo);
  glFramebufferTexture2D(GL_FRAMEBUFFER, GL_COLOR_ATTACHMENT0, GL_TEXTURE_2D, texture, 0);

  win_setRenderProjection(2048, 2048);

  glEnable(GL_BLEND);
  glBlendFunc(GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA);

  Win_TextResource vertexSource = Win_getTextResource(RESOURCE_COMPOSITOR_VERTEX_SHADER);
  GLuint vertexShader = Win_compileShader(GL_VERTEX_SHADER, vertexSource.text, vertexSource.size);

  Win_TextResource fragmentSource = Win_getTextResource(RESOURCE_COMPOSITOR_FRAGMENT_SHADER);
  GLuint fragmentShader = Win_compileShader(GL_FRAGMENT_SHADER, fragmentSource.text, fragmentSource.size);

  GLuint program = Win_createShaderProgram(vertexShader, fragmentShader);

  glDeleteShader(vertexShader);
  glDeleteShader(fragmentShader);

  GraphicsApiContext *context = Memory_request(sizeof(GraphicsApiContext));
  context->handle = handle;
  context->hdc = hdc;
  context->width = width;
  context->height = height;

  context->glrc = glrc;
  context->texture = texture;
  context->fbo = fbo;
  context->program = program;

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
