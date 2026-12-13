typedef struct GraphicsApiContext GraphicsApiContext;
typedef struct GraphicsApi GraphicsApi;
struct GraphicsApi {
  GraphicsApiContext *context;
  void (*drawRectangle)(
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
  );
  void (*renderScreen)(GraphicsApi *api);
  void (*swapBuffer)(GraphicsApi *api);
  void (*drawDebugText)(GraphicsApi *api, s32 x, s32 y, const char* fmt, ...);
};

typedef struct InputApiContext InputApiContext;
typedef struct InputApi InputApi;
struct InputApi {
  InputApiContext *context;
  GamepadState (*readJoy0)(InputApi *api);
};

typedef struct StorageApiContext StorageApiContext;
typedef struct StorageApi StorageApi;
struct StorageApi {
  StorageApiContext *context;
  u8* (*readFile)(StorageApi *api, string_utf8 path);
};

typedef struct PlatformApiContext PlatformApiContext;
typedef struct PlatformApi PlatformApi;
struct PlatformApi {
  PlatformApiContext *context;
 
  GraphicsApi graphics;
  InputApi input;
  StorageApi storage;

  void (*init)(PlatformApi *api);
  s32 (*update)(PlatformApi *api);
  void (*startSession)(PlatformApi *api, u32 width, u32 height); // TODO: Lös detta snyggare
  void (*stopSession)(PlatformApi *api);
  void (*destroy)(PlatformApi *api);
};
