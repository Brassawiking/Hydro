#define WGL_CONTEXT_MAJOR_VERSION_ARB 0x2091
#define WGL_CONTEXT_MINOR_VERSION_ARB 0x2092
#define WGL_CONTEXT_PROFILE_MASK_ARB 0x9126
#define WGL_CONTEXT_COMPATIBILITY_PROFILE_BIT_ARB 0x00000002

typedef char GLchar;
#define GL_UNSIGNED_SHORT_5_6_5 0x8363
#define GL_COLOR_ATTACHMENT0 0x8CE0
#define GL_FRAMEBUFFER 0x8D40
#define GL_RGB565 0x8D62
#define GL_COMPILE_STATUS 0x8B81
#define GL_LINK_STATUS 0x8B82
#define GL_VERTEX_SHADER 0x8B31
#define GL_FRAGMENT_SHADER 0x8B30
#define GL_INFO_LOG_LENGTH 0x8B84

#define LOAD_GL(name) name = (void*)wglGetProcAddress(#name)

// TODO: Initialize to NULL in order to do proper error checking?

HGLRC (WINAPI *wglCreateContextAttribsARB)(HDC, HGLRC, const s32*);

void (APIENTRY *glGenFramebuffers)(GLsizei n, GLuint *framebuffers);
void (APIENTRY *glBindFramebuffer)(GLenum target, GLuint framebuffer);
void (APIENTRY *glFramebufferTexture2D)(GLenum target, GLenum attachment, GLenum textarget, GLuint texture, GLint level);
GLenum (APIENTRY *glCheckFramebufferStatus)(GLenum target);
void (APIENTRY *glDeleteFramebuffers)(GLsizei n, const GLuint *framebuffers);

GLuint (APIENTRY *glCreateShader)(GLenum type);
void (APIENTRY *glShaderSource)(GLuint shader, GLsizei count, const GLchar *const *string, const GLint *length);
void (APIENTRY *glCompileShader)(GLuint shader);
void (APIENTRY *glGetShaderiv)(GLuint shader, GLenum pname, GLint *params);
void (APIENTRY *glDeleteShader)(GLuint shader);
void (APIENTRY *glGetShaderInfoLog)(GLuint shader, GLsizei maxLength, GLsizei *length, GLchar *infoLog);

GLuint (APIENTRY *glCreateProgram)(void);
void (APIENTRY *glAttachShader)(GLuint program, GLuint shader);
void (APIENTRY *glLinkProgram)(GLuint program);
void (APIENTRY *glGetProgramiv)(GLuint program, GLenum pname, GLint *params);
void (APIENTRY *glGetProgramInfoLog)(GLuint program, GLsizei maxLength, GLsizei *length, GLchar *infoLog);
void (APIENTRY *glDeleteProgram)(GLuint program);
void (APIENTRY *glUseProgram)(GLuint program);

GLint (APIENTRY *glGetUniformLocation)(GLuint program, const GLchar *name);
void (APIENTRY *glUniform1i)(GLint location, GLint v0);

HGLRC Win_createOpenGLContext(HDC hdc) {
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

  LOAD_GL(glCreateShader);
  LOAD_GL(glShaderSource);
  LOAD_GL(glCompileShader);
  LOAD_GL(glGetShaderiv);
  LOAD_GL(glDeleteShader);
  LOAD_GL(glGetShaderInfoLog);

  LOAD_GL(glCreateProgram);
  LOAD_GL(glAttachShader);
  LOAD_GL(glLinkProgram);
  LOAD_GL(glGetProgramiv);
  LOAD_GL(glGetProgramInfoLog);
  LOAD_GL(glDeleteProgram);
  LOAD_GL(glUseProgram);

  LOAD_GL(glGetUniformLocation);
  LOAD_GL(glUniform1i);

  return glrc;
}

GLuint Win_compileShader(GLenum type, const char *source, DWORD size) {
  GLuint shader = glCreateShader(type);

  GLint length = (GLint)size;
  glShaderSource(shader, 1, &source, &length);
  glCompileShader(shader);

  GLint success;
  glGetShaderiv(shader, GL_COMPILE_STATUS, &success);

  if (!success) {
    GLint logLength;
    glGetShaderiv(shader, GL_INFO_LOG_LENGTH, &logLength);

    char *log = Memory_request(logLength);
    glGetShaderInfoLog(shader, logLength, NULL, log);
    Log_error("Compilation failed\n%s", log);
    Memory_release(log);

    glDeleteShader(shader);
    return 0;
  }

  return shader;
}

GLuint Win_createShaderProgram(GLuint vertexShader, GLuint fragmentShader) {
  GLuint program = glCreateProgram();

  glAttachShader(program, vertexShader);
  glAttachShader(program, fragmentShader);

  glLinkProgram(program);

  GLint success;
  glGetProgramiv(program, GL_LINK_STATUS, &success);

  if (!success) {
    GLint logLength;
    glGetProgramiv(program, GL_INFO_LOG_LENGTH, &logLength);

    char *log = Memory_request(logLength);
    glGetProgramInfoLog(program, logLength, NULL, log);
    Log_error("Linking failed\n%s", log);
    Memory_release(log);

    glDeleteProgram(program);
    return 0;
  }

  return program;
}
