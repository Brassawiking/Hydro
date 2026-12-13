#include <stdint.h>
#include "../../src/types/types.h"

#define GP0 (*(volatile u32 *)0x08000000)
#define FRAME_COUNTER (*(volatile u32 *)0x08000004)
#define INPUT0 (*(volatile u32 *)0x0A000000)

typedef union {
  u32 raw;
  struct {
    u32 left : 1;
    u32 down : 1;
    u32 right : 1;
    u32 up : 1;
  };
} Input;

typedef union {
  u32 raw;
  struct {
    u32 x : 10;
    u32 y : 10;
    u32 type : 4;
    u32 color : 8;
  };
} DrawCommand;

void main()
{
  u32 currentFrameCount = FRAME_COUNTER;
  DrawCommand drawCommand = {};

  u32 x = 512;
  u32 y = 512;

  while (1) {
    Input input0 = { .raw = INPUT0 };

    if (input0.left) {
      x -= 5;
    }
    if (input0.right) {
      x += 5;
    }
    if (input0.down) {
      y -= 5;
    }
    if (input0.up) {
      y += 5;
    }

    drawCommand.type = 0;
    drawCommand.color = 0b00110000;
    GP0 = drawCommand.raw;

    drawCommand.type = 1;
    drawCommand.x = x;
    drawCommand.y = -y;
    drawCommand.color = 0b00001100;
    GP0 = drawCommand.raw;


    while (FRAME_COUNTER == currentFrameCount) {
      // Wait for next frame
    }
    currentFrameCount = FRAME_COUNTER;
  }
}
