#include <stdint.h>
#include "../../src/types/primitives.h"
#include "../../src/types/gamepad.h"
#include "../../src/hardware/definitions/memory-map.h"

#define VPU_DRAW_COMMAND (*(volatile u32 *)MEMORY_MAP_VPU_DRAW_COMMAND)
#define VPU_FRAME_COUNTER (*(volatile u32 *)MEMORY_MAP_VPU_FRAME_COUNTER)
#define JOY_JOY0_PRESSED (*(volatile u32 *)MEMORY_MAP_JOY_JOY0_PRESSED)
#define JOY_JOY0_DOWN (*(volatile u32 *)MEMORY_MAP_JOY_JOY0_DOWN)
#define JOY_JOY0_UP (*(volatile u32 *)MEMORY_MAP_JOY_JOY0_UP)

void Draw(
  s16 x0, s16 y0, 
  s16 x1, s16 y1, 
  s16 x2, s16 y2, 
  s16 x3, s16 y3,
  u32 color
) {
  VPU_DRAW_COMMAND = ((u32)x0 & 0xFFFF) << 16 | ((u32)y0 & 0xFFFF);
  VPU_DRAW_COMMAND = ((u32)x1 & 0xFFFF) << 16 | ((u32)y1 & 0xFFFF);
  VPU_DRAW_COMMAND = ((u32)x2 & 0xFFFF) << 16 | ((u32)y2 & 0xFFFF);
  VPU_DRAW_COMMAND = ((u32)x3 & 0xFFFF) << 16 | ((u32)y3 & 0xFFFF);
  VPU_DRAW_COMMAND = color;
}

void DrawRectangle(s16 x, s16 y, u16 width, u16 height, u32 color) {
  Draw(
    x, y,
    x + width, y,
    x + width, y + height,
    x, y + height,
    color
  );
}

void main() {
  u32 currentFrameCount = VPU_FRAME_COUNTER;
  while (1) {
    DrawRectangle(0, 0, 940, 560, 0xFF0000FF);
    while (VPU_FRAME_COUNTER == currentFrameCount) {
      // Wait for next frame
    }
    currentFrameCount = VPU_FRAME_COUNTER;
  }
}
