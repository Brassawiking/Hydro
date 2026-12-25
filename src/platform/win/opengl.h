#define WGL_CONTEXT_MAJOR_VERSION_ARB 0x2091
#define WGL_CONTEXT_MINOR_VERSION_ARB 0x2092
#define WGL_CONTEXT_PROFILE_MASK_ARB 0x9126
#define WGL_CONTEXT_COMPATIBILITY_PROFILE_BIT_ARB 0x00000002

#define GL_UNSIGNED_SHORT_5_6_5 0x8363
#define GL_COLOR_ATTACHMENT0 0x8CE0
#define GL_FRAMEBUFFER 0x8D40
#define GL_RGB565 0x8D62

#define LOAD_GL(name) name = (void*)wglGetProcAddress(#name)

// TODO: Initialize to NULL in order to do proper error checking?

HGLRC (WINAPI *wglCreateContextAttribsARB)(HDC, HGLRC, const int*);
void (APIENTRY *glGenFramebuffers)(GLsizei n, GLuint *framebuffers);
void (APIENTRY *glBindFramebuffer)(GLenum target, GLuint framebuffer);
void (APIENTRY *glFramebufferTexture2D)(GLenum target, GLenum attachment, GLenum textarget, GLuint texture, GLint level);
GLenum (APIENTRY *glCheckFramebufferStatus)(GLenum target);
void (APIENTRY *glDeleteFramebuffers)(GLsizei n, const GLuint *framebuffers);

HGLRC createOpenGLContext(HDC hdc) {
  HGLRC tempContext = wglCreateContext(hdc);
  wglMakeCurrent(hdc, tempContext);

  LOAD_GL(wglCreateContextAttribsARB);

  HGLRC glrc = wglCreateContextAttribsARB(hdc, NULL, (s32[]){
    WGL_CONTEXT_MAJOR_VERSION_ARB, 3,
    WGL_CONTEXT_MINOR_VERSION_ARB, 3,
    WGL_CONTEXT_PROFILE_MASK_ARB,
    WGL_CONTEXT_COMPATIBILITY_PROFILE_BIT_ARB,
    0
  });

  wglMakeCurrent(NULL, NULL);
  wglDeleteContext(tempContext);

  wglMakeCurrent(hdc, glrc);

  Log_info("OpenGL: %s", glGetString(GL_VERSION));

  LOAD_GL(glGenFramebuffers);
  LOAD_GL(glBindFramebuffer);
  LOAD_GL(glFramebufferTexture2D);
  LOAD_GL(glCheckFramebufferStatus);
  LOAD_GL(glDeleteFramebuffers);

  return glrc;
}
