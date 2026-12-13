typedef struct {
  u32 width;
  u32 height;
  u32 frameCounter;

  u32 drawCommandBuffer[32];
  u32 drawCommandCount;

  GraphicsApi *api;
} Vpu;

u32 Vpu_read_DRAW_COMMAND(Vpu *vpu) {
  vpu->drawCommandCount = 0;
  return 0;
}

void Vpu_write_DRAW_COMMAND(Vpu *vpu, u32 value) {
  if (vpu->drawCommandCount < 4) {
    vpu->drawCommandBuffer[vpu->drawCommandCount++] = value;
    return;
  }
  
  vpu->api->drawRectangle(
    vpu->api, 
    (s16)(vpu->drawCommandBuffer[0] >> 16),
    (s16)(vpu->drawCommandBuffer[0] >> 0),
    (s16)(vpu->drawCommandBuffer[1] >> 16),
    (s16)(vpu->drawCommandBuffer[1] >> 0),
    (s16)(vpu->drawCommandBuffer[2] >> 16),
    (s16)(vpu->drawCommandBuffer[2] >> 0),
    (s16)(vpu->drawCommandBuffer[3] >> 16),
    (s16)(vpu->drawCommandBuffer[3] >> 0),
    (u8)(value >> 24),
    (u8)(value >> 16),
    (u8)(value >> 8),
    (u8)(value >> 0)
  );
  vpu->drawCommandCount = 0;
}

u32 Vpu_read_FRAME_COUNTER(Vpu *vpu) {
  return vpu->frameCounter;
}

void Vpu_incrementFrameCounter(Vpu *vpu) {
  ++vpu->frameCounter;
}

void Vpu_reset(Vpu *vpu) {
  vpu->frameCounter = 0;
}

Vpu Vpu_create(GraphicsApi *api) {
  return (Vpu) {
    .width = 940,
    .height = 560,
    .api = api
  };
}