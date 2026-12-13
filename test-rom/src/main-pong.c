
#include <stdint.h>
#include "../../src/types/primitives.h"
#include "../../src/types/gamepad.h"
#include "../../src/hardware/definitions/memory-map.h"

#define VPU_DRAW_COMMAND (*(volatile u32 *)MEMORY_MAP_VPU_DRAW_COMMAND)
#define VPU_FRAME_COUNTER (*(volatile u32 *)MEMORY_MAP_VPU_FRAME_COUNTER)
#define JOY_JOY0 (*(volatile u32 *)MEMORY_MAP_JOY_JOY0)

#define SCREEN_WIDTH 940
#define SCREEN_HEIGHT 560

#define BALL_COUNT 500
#define TRAIL_LENGTH 8

#define PADDLE_WIDTH 100
#define PADDLE_HEIGHT 12

#define COLOR_BACKGROUND 0x080818FF
#define COLOR_WHITE      0xFFFFFFFF
#define COLOR_RED        0xFF3030FF
#define COLOR_GREEN      0x30FF60FF
#define COLOR_BLUE       0x3080FFFF
#define COLOR_YELLOW     0xFFFF30FF

static u32 randomSeed = 12345;

u32 Random() {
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
  VPU_DRAW_COMMAND = ((u32)x0 & 0xFFFF) << 16 | ((u32)y0 & 0xFFFF);
  VPU_DRAW_COMMAND = ((u32)x1 & 0xFFFF) << 16 | ((u32)y1 & 0xFFFF);
  VPU_DRAW_COMMAND = ((u32)x2 & 0xFFFF) << 16 | ((u32)y2 & 0xFFFF);
  VPU_DRAW_COMMAND = ((u32)x3 & 0xFFFF) << 16 | ((u32)y3 & 0xFFFF);
  VPU_DRAW_COMMAND = color;
}

void DrawRectangle(s16 x, s16 y, u16 w, u16 h, u32 color) {
  Draw(
    x, y,
    x + w, y,
    x + w, y + h,
    x, y + h,
    color
  );
}

void DrawCircle(s16 x, s16 y, s16 radius, u32 color) {
  Draw(
    x, y - radius,
    x + radius, y,
    x, y + radius,
    x - radius, y,
    color
  );
}

typedef struct {
  s32 x;
  s32 y;
  s32 vx;
  s32 vy;

  u32 radius;
  u32 color;

  s32 trailX[TRAIL_LENGTH];
  s32 trailY[TRAIL_LENGTH];
} Ball;

typedef struct {
  u32 currentFrameCount;

  s32 paddleX;
  s32 paddleY;

  u32 animationFrame;
  u32 score;

  Ball balls[BALL_COUNT];
} GameState;

u32 RandomColor() {
  u32 colors[] = {
    COLOR_RED,
    COLOR_GREEN,
    COLOR_BLUE,
    COLOR_YELLOW,
    0xFF40FFFF,
    0xFF40C0FF,
    0xC040FFFF
  };

  return colors[Random() % 7];
}

void CreateBall(Ball *ball) {
  ball->x = 100 + Random() % 740;
  ball->y = 100 + Random() % 300;

  ball->vx = (Random() % 9) + 2;
  ball->vy = (Random() % 9) + 2;

  if (Random() & 1) ball->vx *= -1;
  if (Random() & 1) ball->vy *= -1;

  ball->radius = (Random() % 8) + 5;
  ball->color = RandomColor();

  for (u32 i = 0; i < TRAIL_LENGTH; i++) {
    ball->trailX[i] = ball->x;
    ball->trailY[i] = ball->y;
  }
}

void Init(GameState *state) {
  state->currentFrameCount = VPU_FRAME_COUNTER;

  state->paddleX = SCREEN_WIDTH / 2;
  state->paddleY = SCREEN_HEIGHT - 50;

  state->animationFrame = 0;
  state->score = 0;

  for (u32 i = 0; i < BALL_COUNT; i++) {
    CreateBall(&state->balls[i]);
  }
}

void UpdateBall(Ball *ball, GameState *state) {
  // Update trail
  for (u32 i = TRAIL_LENGTH - 1; i > 0; i--) {
    ball->trailX[i] = ball->trailX[i - 1];
    ball->trailY[i] = ball->trailY[i - 1];
  }

  ball->trailX[0] = ball->x;
  ball->trailY[0] = ball->y;

  // Move
  ball->x += ball->vx;
  ball->y += ball->vy;

  // Wall collisions
  if (ball->x < ball->radius ||
    ball->x > SCREEN_WIDTH - ball->radius) {
    ball->vx *= -1;
  }

  if (ball->y < ball->radius) {
    ball->vy *= -1;
  }

  // Paddle collision
  if (
    ball->vy > 0 &&
    ball->y + ball->radius >= state->paddleY &&
    ball->y - ball->radius <= state->paddleY + PADDLE_HEIGHT &&
    ball->x >= state->paddleX - PADDLE_WIDTH / 2 &&
    ball->x <= state->paddleX + PADDLE_WIDTH / 2
  ) {
    ball->vy *= -1;
    state->score++;
    ball->color = RandomColor();
  }

  // Bottom collision
  if (ball->y > SCREEN_HEIGHT + ball->radius) {
    CreateBall(ball);
  }
}

void Update(GameState *state) {
  GamepadState input = { .raw = JOY_JOY0 };

  if (input.left || input.go) {
    state->paddleX -= 7;
  }

  if (input.right || input.no) {
    state->paddleX += 7;
  }

  if (state->paddleX < PADDLE_WIDTH / 2) {
    state->paddleX = PADDLE_WIDTH / 2;
  }

  if (state->paddleX > SCREEN_WIDTH - PADDLE_WIDTH / 2) {
    state->paddleX = SCREEN_WIDTH - PADDLE_WIDTH / 2;
  }

  for (u32 i = 0; i < BALL_COUNT; i++) {
    UpdateBall(&state->balls[i], state);
  }

  state->animationFrame++;
}

void RenderBall(Ball *ball) {
  // Draw trail
  for (u32 i = 0; i < TRAIL_LENGTH; i++) {
    u32 radius = ball->radius * (TRAIL_LENGTH - i) / (TRAIL_LENGTH * 2);

    if (radius == 0) radius = 1;

    DrawCircle(
      ball->trailX[i],
      ball->trailY[i],
      radius,
      ball->color & 0xFFFFFF80
    );
  }

  DrawCircle(
    ball->x,
    ball->y,
    ball->radius,
    ball->color
  );
}

void Render(GameState *state) {
    VPU_DRAW_COMMAND;

    DrawRectangle(
      0, 0,
      SCREEN_WIDTH,
      SCREEN_HEIGHT,
      COLOR_BACKGROUND
    );

    // Animated background grid
    for (u32 x = 0; x < SCREEN_WIDTH; x += 40) {
      DrawRectangle(
        x, 0, 1, SCREEN_HEIGHT,
        0x20204040
      );
    }

    for (u32 y = 0; y < SCREEN_HEIGHT; y += 40) {
      DrawRectangle(
        0, y, SCREEN_WIDTH, 1,
        0x20204040
      );
    }

    // Balls
    for (u32 i = 0; i < BALL_COUNT; i++) {
      RenderBall(&state->balls[i]);
    }

    // Paddle
    DrawRectangle(
      state->paddleX - PADDLE_WIDTH / 2,
      state->paddleY,
      PADDLE_WIDTH,
      PADDLE_HEIGHT,
      COLOR_WHITE
    );

    // Paddle decoration
    DrawRectangle(
      state->paddleX - 10,
      state->paddleY - 5,
      20,
      5,
      COLOR_YELLOW
    );

    // Score indicator (visual representation)
    for (u32 i = 0; i < (state->score % 20); i++) {
      DrawRectangle(
        20 + i * 12,
        20,
        8,
        8,
        COLOR_GREEN
      );
    }
}

void main() {
  GameState state = {0};

  Init(&state);

  while (1) {
    Update(&state);
    Render(&state);

    while (VPU_FRAME_COUNTER == state.currentFrameCount) {}

    state.currentFrameCount = VPU_FRAME_COUNTER;
  }
}
