typedef struct { // TODO: Flytta till hardware istället?
  union {
    u32 raw;
    struct {
      u32 left : 1;
      u32 down : 1;
      u32 right : 1;
      u32 up : 1;
      
      u32 help : 1;
      u32 go : 1;
      u32 no : 1;
      u32 yes : 1;

      u32 after : 1;
      u32 before : 1;

      u32 stop : 1;
      u32 play : 1;
    };
  };
} GamepadState;