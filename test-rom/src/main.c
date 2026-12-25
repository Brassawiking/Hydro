#include <stdint.h>
#include "../../src/types/primitives.h"
#include "../../src/types/gamepad.h"
#include "../../src/hardware/definitions/memory-map.h"

#define MMIO_REGISTER(address) (*(volatile u32 *)(address))

#define VPU_DRAW_COMMAND MMIO_REGISTER(MEMORY_MAP_VPU_DRAW_COMMAND)
#define VPU_FRAME_COUNTER MMIO_REGISTER(MEMORY_MAP_VPU_FRAME_COUNTER)
#define JOY_JOY0_PRESSED MMIO_REGISTER(MEMORY_MAP_JOY_JOY0_PRESSED)
#define JOY_JOY0_DOWN MMIO_REGISTER(MEMORY_MAP_JOY_JOY0_DOWN)
#define JOY_JOY0_UP MMIO_REGISTER(MEMORY_MAP_JOY_JOY0_UP)

#define STAR_COUNT 3000

static u32 randomSeed = 12345;

u32 Random() { // TODO: Kanske lägga till hårdvaru-stöd för att få random siffror;
  randomSeed ^= randomSeed << 13;
  randomSeed ^= randomSeed >> 17;
  randomSeed ^= randomSeed << 5;
  return randomSeed;
}

void Draw(
  s16 x0, s16 y0,
  s16 x1, s16 y1,
  s16 x2, s16 y2,
  s16 x3, s16 y3,
  u32 color
) {
  // VPU_DRAW_COMMAND = ((u32)x0 & 0xFFFF) << 16 | ((u32)y0 & 0xFFFF);
  // VPU_DRAW_COMMAND = ((u32)x0 & 0xFFFF) << 16 | ((u32)y0 & 0xFFFF);
  // VPU_DRAW_COMMAND; // Testing command reset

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

typedef struct {
  s32 x;
  s32 y;
  u32 speed;
  u32 size;
} Star;

typedef struct {
  u32 currentFrameCount;

  s32 playerX;
  s32 playerY;

  s32 enemyX;
  s32 enemyY;
  s32 enemyDirection;

  Star stars[STAR_COUNT];
} GameState;

void createStar(Star *star) {
  star->x = Random() % 940;
  star->y = Random() % 560;
  star->speed = (Random() % 15) + 3;
  star->size = (Random() % 6) + 1;
}

void init(GameState *state) {
  state->currentFrameCount = VPU_FRAME_COUNTER;

  state->playerX = 940/2;
  state->playerY = 560/2;

  state->enemyX = 200;
  state->enemyY = 300;
  state->enemyDirection = 1;

  for (u32 i = 0; i < STAR_COUNT; i++) {
    createStar(&state->stars[i]);
  }
}

void update(GameState *state) {
  GamepadState inputPress = { .raw = JOY_JOY0_PRESSED };
  GamepadState inputDown = { .raw = JOY_JOY0_DOWN };
  GamepadState inputUP = { .raw = JOY_JOY0_UP };

  if (inputPress.left || inputDown.go || inputUP.go) {
    state->playerX -= 5;
  }
  if (inputPress.right || inputDown.no || inputUP.no) {
    state->playerX += 5;
  }
  if (inputPress.up || inputDown.help || inputUP.help) {
    state->playerY -= 5;
  }
  if (inputPress.down || inputDown.yes || inputUP.yes) {
    state->playerY += 5;
  }

  for (u32 i = 0; i < STAR_COUNT; i++) {
    if (state->stars[i].y < (560+10)) {
      state->stars[i].y += state->stars[i].speed;
    } else {
      createStar(&state->stars[i]);
      state->stars[i].y = -20;
    }
  }

  state->enemyX += state->enemyDirection * 3;

  u32 enemyMargin = 30;
  if (state->enemyX > (940 - enemyMargin) || state->enemyX < (0 + enemyMargin)) {
    state->enemyDirection *= -1;
  }
}

void render(GameState *state) {
  VPU_DRAW_COMMAND; // Reset command buffer just in case;

  DrawRectangle(0, 0, 940, 560, 0x000000FF);

  for (u32 i = 0; i < STAR_COUNT; i++) {
    Star star = state->stars[i];
    // TODO: Undersök varför höjd och bredd får olika udda/jämnt antal pixlar
    Draw(
      star.x, star.y - star.size,
      star.x + star.size, star.y,
      star.x, star.y + star.size,
      star.x - star.size, star.y,
      Random() | 0x80
    );
  }

  DrawRectangle(state->enemyX - 20, state->enemyY - 5, 40, 10, 0xFFFF00FF);

  DrawRectangle(state->playerX - 20, state->playerY - 5, 40, 10, 0x00FFFFFF);
  DrawRectangle(state->playerX - 5, state->playerY + 5, 10, 30, 0x00FFFFFF);

  DrawRectangle(0, 0, 50, 50, 0xFF000080);
  DrawRectangle(940-50, 0, 50, 50, 0xFF000080);
  DrawRectangle(940-50, 560-50, 50, 50, 0xFF000080);
  DrawRectangle(0, 560-50, 50, 50, 0xFF000080);
}

void main() {
  GameState state = {0};
  init(&state);

  while (1) {
    update(&state);
    render(&state);
    while (VPU_FRAME_COUNTER == state.currentFrameCount) {}
    state.currentFrameCount = VPU_FRAME_COUNTER;
  }
}
