typedef struct {
  u8 *memory;
} Ram;

void Ram_reset(Ram *ram) {
  Log_info();
  if (ram->memory) {
    Memory_release(ram->memory);  
  }

  u32 size = MEMORY_MAP_RAM_END - MEMORY_MAP_RAM_BASE + 1;
  ram->memory = Memory_request(size);
  memset(ram->memory, 0, size);

  if (ram->memory) {
    Log_info("%u MiB", size / (1024 * 1024));
  }
}

void Ram_disable(Ram *ram) {
  Memory_release(ram->memory);
  ram->memory = NULL;
}

Ram Ram_create() {
  return (Ram) {0};
}
