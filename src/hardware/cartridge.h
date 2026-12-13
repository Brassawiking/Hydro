typedef struct {
  u8 *rom;
  u64 romSize;
  string_utf8 romPath;
} Cartridge;

Cartridge* Cartridge_create(string_utf8 romPath, StorageApi *storage) {
  Log_info();

  Cartridge* cartridge = Memory_request(sizeof(Cartridge));
  Memory_claim(romPath);

  // TODO: Read and fill entire rom space
  cartridge->rom = storage->readFile(storage, romPath);
  cartridge->romSize = Memory_sizeof(cartridge->rom);
  cartridge->romPath = romPath;

  // TODO: Error handling

  return cartridge;
}

void Cartridge_destroy(Cartridge *cartridge) {
  Log_info();
  if (!cartridge) return;

  Memory_release(cartridge->rom);
  Memory_release(cartridge->romPath);
  Memory_release(cartridge);
}