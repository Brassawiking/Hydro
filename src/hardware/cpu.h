typedef struct {
  union {
    u32 x[32];
    struct {
      u32 zero;

      u32 ra;
      u32 sp;
      u32 gp;
      u32 tp;

      u32 t0;
      u32 t1;
      u32 t2;

      union {
        u32 s0;
        u32 fp;
      };
      u32 s1;

      u32 a0;
      u32 a1;
      u32 a2;
      u32 a3;
      u32 a4;
      u32 a5;
      u32 a6;
      u32 a7;

      u32 s2;
      u32 s3;
      u32 s4;
      u32 s5;
      u32 s6;
      u32 s7;
      u32 s8;
      u32 s9;
      u32 s10;
      u32 s11;

      u32 t3;
      u32 t4;
      u32 t5;
      u32 t6;
    };
  };
  u32 pc;
  Bus *bus;
} Cpu;

char* Cpu_debugRegisterColor(u32 value) {
  return value ? LOG_COLOR_YELLOW : LOG_COLOR_CYAN;
}

void Cpu_debug(Cpu *cpu) {
  printf(
    "%sPC   = %08X  %szero = %08X  %sra   = %08X  %ssp   = %08X\n"
    "%sgp   = %08X  %stp   = %08X  %st0   = %08X  %st1   = %08X\n"
    "%st2   = %08X  %ss0/fp= %08X  %ss1   = %08X  %sa0   = %08X\n"
    "%sa1   = %08X  %sa2   = %08X  %sa3   = %08X  %sa4   = %08X\n"
    "%sa5   = %08X  %sa6   = %08X  %sa7   = %08X  %ss2   = %08X\n"
    "%ss3   = %08X  %ss4   = %08X  %ss5   = %08X  %ss6   = %08X\n"
    "%ss7   = %08X  %ss8   = %08X  %ss9   = %08X  %ss10  = %08X\n"
    "%ss11  = %08X  %st3   = %08X  %st4   = %08X  %st5   = %08X\n"
    "%st6   = %08X"
    "%s\n",

    Cpu_debugRegisterColor(cpu->pc), cpu->pc,
    Cpu_debugRegisterColor(cpu->zero), cpu->zero,
    Cpu_debugRegisterColor(cpu->ra), cpu->ra,
    Cpu_debugRegisterColor(cpu->sp), cpu->sp,

    Cpu_debugRegisterColor(cpu->gp), cpu->gp,
    Cpu_debugRegisterColor(cpu->tp), cpu->tp,
    Cpu_debugRegisterColor(cpu->t0), cpu->t0,
    Cpu_debugRegisterColor(cpu->t1), cpu->t1,

    Cpu_debugRegisterColor(cpu->t2), cpu->t2,
    Cpu_debugRegisterColor(cpu->s0), cpu->s0,
    Cpu_debugRegisterColor(cpu->s1), cpu->s1,
    Cpu_debugRegisterColor(cpu->a0), cpu->a0,

    Cpu_debugRegisterColor(cpu->a1), cpu->a1,
    Cpu_debugRegisterColor(cpu->a2), cpu->a2,
    Cpu_debugRegisterColor(cpu->a3), cpu->a3,
    Cpu_debugRegisterColor(cpu->a4), cpu->a4,

    Cpu_debugRegisterColor(cpu->a5), cpu->a5,
    Cpu_debugRegisterColor(cpu->a6), cpu->a6,
    Cpu_debugRegisterColor(cpu->a7), cpu->a7,
    Cpu_debugRegisterColor(cpu->s2), cpu->s2,

    Cpu_debugRegisterColor(cpu->s3), cpu->s3,
    Cpu_debugRegisterColor(cpu->s4), cpu->s4,
    Cpu_debugRegisterColor(cpu->s5), cpu->s5,
    Cpu_debugRegisterColor(cpu->s6), cpu->s6,

    Cpu_debugRegisterColor(cpu->s7), cpu->s7,
    Cpu_debugRegisterColor(cpu->s8), cpu->s8,
    Cpu_debugRegisterColor(cpu->s9), cpu->s9,
    Cpu_debugRegisterColor(cpu->s10), cpu->s10,

    Cpu_debugRegisterColor(cpu->s11), cpu->s11,
    Cpu_debugRegisterColor(cpu->t3), cpu->t3,
    Cpu_debugRegisterColor(cpu->t4), cpu->t4,
    Cpu_debugRegisterColor(cpu->t5), cpu->t5,

    Cpu_debugRegisterColor(cpu->t6), cpu->t6,

    LOG_COLOR_RESET
  );
}

/*
  Important notes:
  - C spec says the following operators returns 0 and 1: <, >, <=, >=, ==, !=
  - We use this fact to avoid some extra ternary work for instructions
*/
s32 Cpu_step(Cpu *cpu) {
  Instruction instruction = { .raw = Bus_read32(cpu->bus, cpu->pc) };

  switch (instruction.opcode) {
    case OPCODE_LOAD:
      switch (instruction.LOAD.funct3) {
        case LOAD_LB:
          cpu->x[instruction.LOAD.rd] = SIGN_EXTEND(
            Bus_read8(
              cpu->bus,
              cpu->x[instruction.LOAD.rs1] + SIGN_EXTEND(instruction.LOAD.imm, 0x800)
            ), 
            0x80
          );
          cpu->zero = 0;
          cpu->pc += 4;
          return CYCLE_COST_MEMORY;

        case LOAD_LH:
          cpu->x[instruction.LOAD.rd] = SIGN_EXTEND(
            Bus_read16(
              cpu->bus,
              cpu->x[instruction.LOAD.rs1] + SIGN_EXTEND(instruction.LOAD.imm, 0x800)
            ), 
            0x8000
          );
          cpu->zero = 0;
          cpu->pc += 4;
          return CYCLE_COST_MEMORY;

        case LOAD_LW:
          cpu->x[instruction.LOAD.rd] = Bus_read32(
            cpu->bus,
            cpu->x[instruction.LOAD.rs1] + SIGN_EXTEND(instruction.LOAD.imm, 0x800)
          );
          cpu->zero = 0;
          cpu->pc += 4;
          return CYCLE_COST_MEMORY;

        case LOAD_LBU:
          cpu->x[instruction.LOAD.rd] = Bus_read8(
            cpu->bus,
            cpu->x[instruction.LOAD.rs1] + SIGN_EXTEND(instruction.LOAD.imm, 0x800)
          );
          cpu->zero = 0;
          cpu->pc += 4;
          return CYCLE_COST_MEMORY;

        case LOAD_LHU:
          cpu->x[instruction.LOAD.rd] = Bus_read16(
            cpu->bus,
            cpu->x[instruction.LOAD.rs1] + SIGN_EXTEND(instruction.LOAD.imm, 0x800)
          );
          cpu->zero = 0;
          cpu->pc += 4;
          return CYCLE_COST_MEMORY;

        default:
          return INVALID_INSTRUCTION;
      }

    case OPCODE_MISC_MEM:
      switch (instruction.MISC_MEM.funct3) {
        case MISC_MEM_FENCE:
          cpu->pc += 4;
          return CYCLE_COST_GENERAL;
    
        default:
          return INVALID_INSTRUCTION;
      }

    case OPCODE_OP_IMM: {
      switch (instruction.OP_IMM.funct3) {
        case OP_IMM_ADDI:
          cpu->x[instruction.OP_IMM.rd] = cpu->x[instruction.OP_IMM.rs1] + SIGN_EXTEND(instruction.OP_IMM.imm, 0x800);
          cpu->zero = 0;
          cpu->pc += 4;
          return CYCLE_COST_GENERAL;

        case OP_IMM_SLLI:
          if (instruction.OP_IMM.imm >> 5) return INVALID_INSTRUCTION;

          cpu->x[instruction.OP_IMM.rd] = cpu->x[instruction.OP_IMM.rs1] << (instruction.OP_IMM.imm & 0x1F);
          cpu->zero = 0;
          cpu->pc += 4;
          return CYCLE_COST_GENERAL;

        case OP_IMM_SLTI:
          cpu->x[instruction.OP_IMM.rd] = (s32)cpu->x[instruction.OP_IMM.rs1] < (s32)SIGN_EXTEND(instruction.OP_IMM.imm, 0x800);
          cpu->zero = 0;
          cpu->pc += 4;
          return CYCLE_COST_GENERAL;

        case OP_IMM_SLTIU:
          cpu->x[instruction.OP_IMM.rd] = cpu->x[instruction.OP_IMM.rs1] < SIGN_EXTEND(instruction.OP_IMM.imm, 0x800);
          cpu->zero = 0;
          cpu->pc += 4;
          return CYCLE_COST_GENERAL;

        case OP_IMM_XORI:
          cpu->x[instruction.OP_IMM.rd] = cpu->x[instruction.OP_IMM.rs1] ^ SIGN_EXTEND(instruction.OP_IMM.imm, 0x800);
          cpu->zero = 0;
          cpu->pc += 4;
          return CYCLE_COST_GENERAL;

        case OP_IMM_SRLI_OR_SRAI:
          switch(instruction.OP_IMM.imm >> 5) {
            case OP_IMM_SRLI:
              cpu->x[instruction.OP_IMM.rd] = cpu->x[instruction.OP_IMM.rs1] >> (instruction.OP_IMM.imm & 0x1F);
              cpu->zero = 0;
              cpu->pc += 4;
              return CYCLE_COST_GENERAL;
            
            case OP_IMM_SRAI:
              // TODO: Signed shift may need to be double checked?
              cpu->x[instruction.OP_IMM.rd] = (s32)cpu->x[instruction.OP_IMM.rs1] >> (instruction.OP_IMM.imm & 0x1F);
              cpu->zero = 0;
              cpu->pc += 4;
              return CYCLE_COST_GENERAL;
            
            default:
              return INVALID_INSTRUCTION;
          }

        case OP_IMM_ORI:
          cpu->x[instruction.OP_IMM.rd] = cpu->x[instruction.OP_IMM.rs1] | SIGN_EXTEND(instruction.OP_IMM.imm, 0x800);
          cpu->zero = 0;
          cpu->pc += 4;
          return CYCLE_COST_GENERAL;

        case OP_IMM_ANDI:
          cpu->x[instruction.OP_IMM.rd] = cpu->x[instruction.OP_IMM.rs1] & SIGN_EXTEND(instruction.OP_IMM.imm, 0x800);
          cpu->zero = 0;
          cpu->pc += 4;
          return CYCLE_COST_GENERAL;

        default:
          return INVALID_INSTRUCTION;
      }
    }

    case OPCODE_AUIPC:
      cpu->x[instruction.AUIPC.rd] = cpu->pc + (instruction.AUIPC.imm_31_12 << 12);
      cpu->zero = 0;
      cpu->pc += 4;
      return CYCLE_COST_GENERAL;

    case OPCODE_STORE:
      switch (instruction.STORE.funct3) {
        case STORE_SB:
          Bus_write8(
            cpu->bus,
            cpu->x[instruction.STORE.rs1] + SIGN_EXTEND(
              (instruction.STORE.imm_11_5 << 5)
              | instruction.STORE.imm_4_0,
              0x800
            ),
            cpu->x[instruction.STORE.rs2]
          );
          cpu->pc += 4;
          return CYCLE_COST_MEMORY;

        case STORE_SH:
          Bus_write16(
            cpu->bus,
            cpu->x[instruction.STORE.rs1] + SIGN_EXTEND(
              (instruction.STORE.imm_11_5 << 5)
              | instruction.STORE.imm_4_0,
              0x800
            ),
            cpu->x[instruction.STORE.rs2]
          );
          cpu->pc += 4;
          return CYCLE_COST_MEMORY;

        case STORE_SW:
          Bus_write32(
            cpu->bus,
            cpu->x[instruction.STORE.rs1] + SIGN_EXTEND(
              (instruction.STORE.imm_11_5 << 5)
              | instruction.STORE.imm_4_0,
              0x800
            ),
            cpu->x[instruction.STORE.rs2]
          );
          cpu->pc += 4;
          return CYCLE_COST_MEMORY;

        default:
          return INVALID_INSTRUCTION;
      }

    case OPCODE_OP:
      switch (OP_KEY(instruction.OP.funct3, instruction.OP.funct7)) {
        case OP_ADD:
          cpu->x[instruction.OP.rd] = cpu->x[instruction.OP.rs1] + cpu->x[instruction.OP.rs2];
          cpu->zero = 0;
          cpu->pc += 4;
          return CYCLE_COST_GENERAL;

        case OP_MUL:
          cpu->x[instruction.OP.rd] = cpu->x[instruction.OP.rs1] * cpu->x[instruction.OP.rs2];
          cpu->zero = 0;
          cpu->pc += 4;
          return CYCLE_COST_GENERAL;
        
        case OP_SUB:
          cpu->x[instruction.OP.rd] = cpu->x[instruction.OP.rs1] - cpu->x[instruction.OP.rs2];
          cpu->zero = 0;
          cpu->pc += 4;
          return CYCLE_COST_GENERAL;

        case OP_SLL:
          cpu->x[instruction.OP.rd] = cpu->x[instruction.OP.rs1] << (cpu->x[instruction.OP.rs2] & 0x1F);
          cpu->zero = 0;
          cpu->pc += 4;
          return CYCLE_COST_GENERAL;

        case OP_MULH:
          // TODO: Signed shift may need to be double checked?
          cpu->x[instruction.OP.rd] = (u32)((s64)(s32)cpu->x[instruction.OP.rs1] * (s64)(s32)cpu->x[instruction.OP.rs2] >> 32);
          cpu->zero = 0;
          cpu->pc += 4;
          return CYCLE_COST_GENERAL;

        case OP_SLT:
          cpu->x[instruction.OP.rd] = (s32)cpu->x[instruction.OP.rs1] < (s32)cpu->x[instruction.OP.rs2];
          cpu->zero = 0;
          cpu->pc += 4;
          return CYCLE_COST_GENERAL;

        case OP_MULHSU:
          // TODO: Signed shift may need to be double checked?
          cpu->x[instruction.OP.rd] = (u32)((s64)(s32)cpu->x[instruction.OP.rs1] * (s64)cpu->x[instruction.OP.rs2] >> 32);
          cpu->zero = 0;
          cpu->pc += 4;
          return CYCLE_COST_GENERAL;

        case OP_SLTU:
          cpu->x[instruction.OP.rd] = cpu->x[instruction.OP.rs1] < cpu->x[instruction.OP.rs2];
          cpu->zero = 0;
          cpu->pc += 4;
          return CYCLE_COST_GENERAL;

        case OP_MULHU:
          cpu->x[instruction.OP.rd] = (u32)((u64)cpu->x[instruction.OP.rs1] * (u64)cpu->x[instruction.OP.rs2] >> 32);
          cpu->zero = 0;
          cpu->pc += 4;
          return CYCLE_COST_GENERAL;

        case OP_XOR:
          cpu->x[instruction.OP.rd] = cpu->x[instruction.OP.rs1] ^ cpu->x[instruction.OP.rs2];
          cpu->zero = 0;
          cpu->pc += 4;
          return CYCLE_COST_GENERAL;

        case OP_DIV:
          cpu->x[instruction.OP.rd] = cpu->x[instruction.OP.rs2]
            ? cpu->x[instruction.OP.rs1] == 0x80000000 && cpu->x[instruction.OP.rs2] == 0xFFFFFFFF
              ? 0x80000000
              : (s32)cpu->x[instruction.OP.rs1] / (s32)cpu->x[instruction.OP.rs2]
            : 0xFFFFFFFF;
          cpu->zero = 0;
          cpu->pc += 4;
          return CYCLE_COST_GENERAL;

        case OP_SRL:
          cpu->x[instruction.OP.rd] = cpu->x[instruction.OP.rs1] >> (cpu->x[instruction.OP.rs2] & 0x1F);
          cpu->zero = 0;
          cpu->pc += 4;
          return CYCLE_COST_GENERAL;

        case OP_DIVU:
          cpu->x[instruction.OP.rd] = cpu->x[instruction.OP.rs2]
            ? cpu->x[instruction.OP.rs1] / cpu->x[instruction.OP.rs2]
            : 0xFFFFFFFF;
          cpu->zero = 0;
          cpu->pc += 4;
          return CYCLE_COST_GENERAL;

        case OP_SRA:
          // TODO: Signed shift may need to be double checked?
          cpu->x[instruction.OP.rd] = (s32)cpu->x[instruction.OP.rs1] >> (cpu->x[instruction.OP.rs2] & 0x1F);
          cpu->zero = 0;
          cpu->pc += 4;
          return CYCLE_COST_GENERAL;

        case OP_OR:
          cpu->x[instruction.OP.rd] = cpu->x[instruction.OP.rs1] | cpu->x[instruction.OP.rs2];
          cpu->zero = 0;
          cpu->pc += 4;
          return CYCLE_COST_GENERAL;

        case OP_REM:
          cpu->x[instruction.OP.rd] = cpu->x[instruction.OP.rs2]
            ? cpu->x[instruction.OP.rs1] == 0x80000000 && cpu->x[instruction.OP.rs2] == 0xFFFFFFFF
              ? 0
              : (s32)cpu->x[instruction.OP.rs1] % (s32)cpu->x[instruction.OP.rs2]
            : cpu->x[instruction.OP.rs1];
          cpu->zero = 0;
          cpu->pc += 4;
          return CYCLE_COST_GENERAL;

        case OP_AND:
          cpu->x[instruction.OP.rd] = cpu->x[instruction.OP.rs1] & cpu->x[instruction.OP.rs2];
          cpu->zero = 0;
          cpu->pc += 4;
          return CYCLE_COST_GENERAL;

        case OP_REMU:
          cpu->x[instruction.OP.rd] = cpu->x[instruction.OP.rs2]
            ? cpu->x[instruction.OP.rs1] % cpu->x[instruction.OP.rs2]
            : cpu->x[instruction.OP.rs1];
          cpu->zero = 0;
          cpu->pc += 4;
          return CYCLE_COST_GENERAL;

        default:
          return INVALID_INSTRUCTION;
      }

    case OPCODE_LUI:
      cpu->x[instruction.LUI.rd] = instruction.LUI.imm_31_12 << 12;
      cpu->zero = 0;
      cpu->pc += 4;
      return CYCLE_COST_GENERAL;

    case OPCODE_BRANCH:
      switch (instruction.BRANCH.funct3) {
        case BRANCH_BEQ:
          cpu->pc += 4 + (cpu->x[instruction.BRANCH.rs1] == cpu->x[instruction.BRANCH.rs2]) *
            ((s32)SIGN_EXTEND(
              (instruction.BRANCH.imm_12 << 12) 
              | (instruction.BRANCH.imm_11 << 11) 
              | (instruction.BRANCH.imm_10_5 << 5) 
              | (instruction.BRANCH.imm_4_1 << 1),
              0x1000
            ) - 4);
          return CYCLE_COST_BRANCH;

        case BRANCH_BNE:
          cpu->pc += 4 + (cpu->x[instruction.BRANCH.rs1] != cpu->x[instruction.BRANCH.rs2]) *
              ((s32)SIGN_EXTEND(
                (instruction.BRANCH.imm_12 << 12) 
                | (instruction.BRANCH.imm_11 << 11) 
                | (instruction.BRANCH.imm_10_5 << 5) 
                | (instruction.BRANCH.imm_4_1 << 1),
                0x1000
              ) - 4);
          return CYCLE_COST_BRANCH;

        case BRANCH_BLT:
          cpu->pc += 4 + ((s32)cpu->x[instruction.BRANCH.rs1] < (s32)cpu->x[instruction.BRANCH.rs2]) *
            ((s32)SIGN_EXTEND(
              (instruction.BRANCH.imm_12 << 12) 
              | (instruction.BRANCH.imm_11 << 11) 
              | (instruction.BRANCH.imm_10_5 << 5) 
              | (instruction.BRANCH.imm_4_1 << 1),
              0x1000
            ) - 4);
          return CYCLE_COST_BRANCH;

        case BRANCH_BGE:
          cpu->pc += 4 + ((s32)cpu->x[instruction.BRANCH.rs1] >= (s32)cpu->x[instruction.BRANCH.rs2]) *
            ((s32)SIGN_EXTEND(
              (instruction.BRANCH.imm_12 << 12) 
              | (instruction.BRANCH.imm_11 << 11) 
              | (instruction.BRANCH.imm_10_5 << 5) 
              | (instruction.BRANCH.imm_4_1 << 1),
              0x1000
            ) - 4);
          return CYCLE_COST_BRANCH;

        case BRANCH_BLTU:
          cpu->pc += 4 + (cpu->x[instruction.BRANCH.rs1] < cpu->x[instruction.BRANCH.rs2]) *
            ((s32)SIGN_EXTEND(
              (instruction.BRANCH.imm_12 << 12) 
              | (instruction.BRANCH.imm_11 << 11) 
              | (instruction.BRANCH.imm_10_5 << 5) 
              | (instruction.BRANCH.imm_4_1 << 1),
              0x1000
            ) - 4);
          return CYCLE_COST_BRANCH;

        case BRANCH_BGEU:
          cpu->pc += 4 + (cpu->x[instruction.BRANCH.rs1] >= cpu->x[instruction.BRANCH.rs2]) *
            ((s32)SIGN_EXTEND(
              (instruction.BRANCH.imm_12 << 12) 
              | (instruction.BRANCH.imm_11 << 11) 
              | (instruction.BRANCH.imm_10_5 << 5) 
              | (instruction.BRANCH.imm_4_1 << 1),
              0x1000
            ) - 4);
          return CYCLE_COST_BRANCH;
        
        default: 
          return INVALID_INSTRUCTION;
      }

    // TODO: Assert 4 byte aligned when IALIGN=32
    case OPCODE_JALR: {
      u32 target = (cpu->x[instruction.JALR.rs1] + SIGN_EXTEND(instruction.JALR.imm, 0x800)) & 0xFFFFFFFE;
      cpu->x[instruction.JALR.rd] = cpu->pc + 4;
      cpu->zero = 0;
      cpu->pc = target;
      return CYCLE_COST_GENERAL;
    }

    // TODO: Assert 4 byte aligned when IALIGN=32
    case OPCODE_JAL:
      cpu->x[instruction.JAL.rd] = cpu->pc + 4;
      cpu->zero = 0;

      cpu->pc += (s32)SIGN_EXTEND(
        (instruction.JAL.imm_20 << 20) 
        | (instruction.JAL.imm_19_12 << 12) 
        | (instruction.JAL.imm_11 << 11) 
        | (instruction.JAL.imm_10_1 << 1),
        0x100000
      );
      return CYCLE_COST_GENERAL;
    
    case OPCODE_SYSTEM:
      if (instruction.SYSTEM.funct3 || instruction.SYSTEM.rs1 || instruction.SYSTEM.rd) return INVALID_INSTRUCTION;

      switch (instruction.SYSTEM.imm) {
        case SYSTEM_EBREAK:
          Cpu_debug(cpu);
          printf("Press Enter to continue...");
          getchar();
          cpu->pc += 4;
          return CYCLE_COST_NONE;

        case SYSTEM_ECALL:
          // TODO: Add debugging tools here
          printf("ECALL at PC = %u\n", cpu->pc);
          cpu->pc += 4;
          return CYCLE_COST_NONE;
      
        default:
          return INVALID_INSTRUCTION;
      }
  
    default:
      return INVALID_INSTRUCTION;
  }
}

void Cpu_reset(Cpu *cpu) {
  *cpu = (Cpu) {
    .bus = cpu->bus
  };
}

Cpu Cpu_create(Bus *bus) {
  return (Cpu) {
    .bus = bus
  };
}