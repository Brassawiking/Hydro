typedef struct {
  Cartridge *cartridge;
  Ram *ram;
  Vpu *vpu;
  Joy *joy;
} Bus;

u8 Bus_read8(Bus *bus, u32 address) {
  if (address <= MEMORY_MAP_ROM_END) return address < bus->cartridge->romSize ? bus->cartridge->rom[address] : 0;
  if (address <= MEMORY_MAP_RAM_END) return bus->ram->memory[address - MEMORY_MAP_RAM_BASE];
  return 0;
}

u16 Bus_read16(Bus *bus, u32 address) {
  return (u16)Bus_read8(bus, address)
    | ((u16)Bus_read8(bus, address + 1) << 8);
}

u32 Bus_read32(Bus *bus, u32 address) {
  if (address < MEMORY_MAP_ROM_END - 3) {
    return (u32)Bus_read8(bus, address)
      | ((u32)Bus_read8(bus, address + 1) << 8)
      | ((u32)Bus_read8(bus, address + 2) << 16)
      | ((u32)Bus_read8(bus, address + 3) << 24);
  }

  switch (address) {
    case MEMORY_MAP_VPU_DRAW_COMMAND: return Vpu_read_DRAW_COMMAND(bus->vpu);
    case MEMORY_MAP_VPU_FRAME_COUNTER: return Vpu_read_FRAME_COUNTER(bus->vpu);
    case MEMORY_MAP_JOY_JOY0_PRESSED: return Joy_read_JOY0_PRESSED(bus->joy);
    case MEMORY_MAP_JOY_JOY0_DOWN: return Joy_read_JOY0_DOWN(bus->joy);
    case MEMORY_MAP_JOY_JOY0_UP: return Joy_read_JOY0_UP(bus->joy);
    default:
      return (u32)Bus_read8(bus, address)
        | ((u32)Bus_read8(bus, address + 1) << 8)
        | ((u32)Bus_read8(bus, address + 2) << 16)
        | ((u32)Bus_read8(bus, address + 3) << 24);
  }
}

void Bus_write8(Bus *bus, u32 address, u8 value) {
  if (address >= MEMORY_MAP_RAM_BASE && address <= MEMORY_MAP_RAM_END) {
    bus->ram->memory[address - MEMORY_MAP_RAM_BASE] = value;
    return;
  }
}

void Bus_write16(Bus *bus, u32 address, u16 value) {
  Bus_write8(bus, address, (u8)value);
  Bus_write8(bus, address + 1, (u8)(value >> 8));
}

void Bus_write32(Bus *bus, u32 address, u32 value) {
  switch (address) {
    case MEMORY_MAP_VPU_DRAW_COMMAND: return Vpu_write_DRAW_COMMAND(bus->vpu, value);
    default: 
      Bus_write8(bus, address, (u8)value);
      Bus_write8(bus, address + 1, (u8)(value >> 8));
      Bus_write8(bus, address + 2, (u8)(value >> 16));
      Bus_write8(bus, address + 3, (u8)(value >> 24));
  }
}

Bus Bus_create(Ram *ram, Vpu *vpu, Joy *joy) {
  return (Bus) {
    .cartridge = NULL,
    .ram = ram,
    .vpu = vpu,
    .joy = joy
  };
}
