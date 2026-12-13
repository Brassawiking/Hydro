typedef struct {
  Power power;
  Cartridge *cartridge;

  Cpu cpu;
  Bus bus;
  Vpu vpu;
  Joy joy;
  Ram ram;

  PlatformApi *api;
} Hydro;

Hydro* Hydro_unboxAndHookUp(PlatformApi *api) {
  Hydro *hydro = Memory_request(sizeof(Hydro));
  *hydro = (Hydro){0};

  hydro->ram = Ram_create();
  hydro->vpu = Vpu_create(&api->graphics);
  hydro->joy = Joy_create(&api->input);
  hydro->bus = Bus_create(&hydro->ram, &hydro->vpu, &hydro->joy);
  hydro->cpu = Cpu_create(&hydro->bus);
  
  hydro->api = api;

  return hydro;
}

void Hydro_removeCartridge(Hydro *hydro) {
  Log_info();

  if (hydro->cartridge) {
    hydro->bus.cartridge = NULL;

    Cartridge_destroy(hydro->cartridge);
    hydro->cartridge = NULL;
  }
}

void Hydro_insertCartridge(Hydro *hydro, string_utf8 romPath) {
  Log_info("%s", romPath);
  
  Hydro_removeCartridge(hydro);
  hydro->cartridge = Cartridge_create(romPath, &hydro->api->storage);
  hydro->bus.cartridge = hydro->cartridge;
}

s32 Hydro_startSession(Hydro *hydro) {
  Debug_checkpoint();
  Log_info();
  hydro->api->startSession(hydro->api, hydro->vpu.width, hydro->vpu.height); // TODO: Lös detta snyggare

  Ram_reset(&hydro->ram);
  Cpu_reset(&hydro->cpu);
  Vpu_reset(&hydro->vpu);

  return 0;
}

void Hydro_stopSession(Hydro *hydro) {
  Debug_checkpoint();
  Log_info();

  hydro->api->stopSession(hydro->api);
  Ram_disable(&hydro->ram);
}

s32 Hydro_power(Hydro *hydro) {
  Debug_checkpoint();
  Log_info("Standby");

  hydro->power = POWER_STANDBY;
  hydro->api->init(hydro->api);

  while (hydro->power) {
    Debug_checkpoint();
    u64 startTime = getTimeNs();
    u64 hostStartTicks = __rdtsc();

    if (!hydro->api->update(hydro->api)) {
      Log_info("Off");
      if (hydro->power == POWER_ON) {
        Hydro_stopSession(hydro);
      }
      hydro->power = POWER_OFF;
    }

    if (hydro->cartridge != NULL && hydro->power == POWER_STANDBY) {
      Debug_checkpoint();
      Log_info("ON");

      if (Hydro_startSession(hydro) < 0) {
        Log_error("Failed to start session");
        return -1;
      }
      hydro->power = POWER_ON;
    }

    if (hydro->cartridge == NULL && hydro->power == POWER_ON) {
      Debug_checkpoint();
      Log_info("STANDBY");
      Hydro_stopSession(hydro);
      hydro->power = POWER_STANDBY;
    }

    if (hydro->power == POWER_ON) {
      Debug_checkpoint();
      u32 guestInstructions = 0;
      u32 guestCycleCount = 0;
      u32 guestCycleBudget = 1 << 21;

      Debug_checkpoint();
      while (guestCycleCount < guestCycleBudget) {
        s32 guestCycleCost = Cpu_step(&hydro->cpu);

        if (guestCycleCost < 0) {
          Log_error("Invalid instruction");
          return 0;
        }

        ++guestInstructions;
        guestCycleCount += guestCycleCost;
      }

      Debug_checkpoint();
      hydro->api->graphics.renderScreen(&hydro->api->graphics);

      u64 hostTicks = __rdtsc() - hostStartTicks;
      u64 duration = getTimeNs() - startTime;

      f64 averageInstructionCycleCost = (f64)guestCycleCount / guestInstructions;
      f64 overheadFactor = (f64)hostTicks / guestCycleCount;

      Debug_checkpoint();
      hydro->api->graphics.drawDebugText(&hydro->api->graphics, 0, 0, "Duration: %.3f ms\n", duration / 1000000.0);
      hydro->api->graphics.drawDebugText(&hydro->api->graphics, 0, 20, "Guest instructions: %u\n", guestInstructions);
      hydro->api->graphics.drawDebugText(&hydro->api->graphics, 0, 40, "Guest cycles: %u\n", guestCycleCount);
      hydro->api->graphics.drawDebugText(&hydro->api->graphics, 0, 60, "Guest average cycles per instruction: %.2f\n", averageInstructionCycleCost);
      hydro->api->graphics.drawDebugText(&hydro->api->graphics, 0, 80, "Guest CPU: %.2fMHz\n", 60 * (f32)guestCycleCount / 1000000);
      hydro->api->graphics.drawDebugText(&hydro->api->graphics, 0, 100, "Host ticks: %llu\n", hostTicks);
      hydro->api->graphics.drawDebugText(&hydro->api->graphics, 0, 120, "Host overhead factor: %.2f\n", overheadFactor);
      hydro->api->graphics.drawDebugText(&hydro->api->graphics, 0, 140, "Host estimated CPU needed: %.2fMHz\n", 60 * guestCycleCount * overheadFactor / 1000000);

      Debug_checkpoint();
      hydro->api->graphics.swapBuffer(&hydro->api->graphics);
      Vpu_incrementFrameCounter(&hydro->vpu);
    }
  }

  Hydro_removeCartridge(hydro);
  Memory_release(hydro);
  hydro->api->destroy(hydro->api);
  return 0;
}
