
#include <stdint.h>
#include "../../src/types/primitives.h"
#include "../../src/hardware/definitions/memory-map.h"

#define VPU_DRAW_COMMAND (*(volatile u32 *)MEMORY_MAP_VPU_DRAW_COMMAND)
#define VPU_FRAME_COUNTER (*(volatile u32 *)MEMORY_MAP_VPU_FRAME_COUNTER)

#define WIDTH 940
#define HEIGHT 560

#define CX 470
#define CY 280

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

u32 lerp(u32 a, u32 b, u32 t) {
    return (a * (1000 - t) + b * t) / 1000;
}

void clearScreen() {
  Draw(
      0, 0,
      WIDTH, 0,
      WIDTH, HEIGHT,
      0, HEIGHT,
      0x000000FF
  );
}

void render(u32 t) {
  clearScreen();

  if (t > 1000) t = 1000;

  u32 x0 = lerp(0, 940, t);
  u32 y0 = lerp(0, 560, t);

  u32 x1 = lerp(940, 940, t);
  u32 y1 = lerp(0, 560, t);

  u32 x2 = lerp(940, 0, t);
  u32 y2 = lerp(560, 0, t);

  u32 x3 = lerp(0, 0, t);
  u32 y3 = lerp(560, 0, t);

  u32 startColor = 0x35D6BF00;
  u32 endColor = 0x6845EFFF;

  u8 r = lerp((startColor >> 24) & 0xFF, (endColor >> 24) & 0xFF, t);
  u8 g = lerp((startColor >> 16) & 0xFF, (endColor >> 16) & 0xFF, t);
  u8 b = lerp((startColor >> 8) & 0xFF, (endColor >> 8) & 0xFF, t);
  u8 a = lerp((startColor >> 0) & 0xFF, (endColor >> 0) & 0xFF, t);

  Draw(
    x0, y0,
    x1, y1,
    x2, y2,
    x3, y3,
    r << 24 | g << 16 | b << 8 | a
  );
}

void main() {
  u32 start = VPU_FRAME_COUNTER;
  u32 current = start;

  u32 animationFrame = 0;
  u32 duration = 90;
  while (animationFrame < duration) {
    render(animationFrame * 1000 / duration);

    while (VPU_FRAME_COUNTER == current) {}
    current = VPU_FRAME_COUNTER;
    ++animationFrame;
  }

  clearScreen();
  while (VPU_FRAME_COUNTER == current) {}
  clearScreen();
  while (VPU_FRAME_COUNTER == current) {}

  while (1) {
    VPU_DRAW_COMMAND;
  }
}
