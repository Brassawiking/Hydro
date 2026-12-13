#define INVALID_INSTRUCTION -1
#define CYCLE_COST_NONE 0
#define CYCLE_COST_GENERAL 1
#define CYCLE_COST_BRANCH 3
#define CYCLE_COST_MEMORY 5

typedef enum {
  OPCODE_LOAD = 0x03,
  OPCODE_MISC_MEM = 0x0F,
  OPCODE_OP_IMM = 0x13,
  OPCODE_AUIPC = 0x17,
  OPCODE_STORE = 0x23,
  OPCODE_OP = 0x33,
  OPCODE_LUI = 0x37,
  OPCODE_BRANCH = 0x63,
  OPCODE_JALR = 0x67,
  OPCODE_JAL = 0x6F,
  OPCODE_SYSTEM = 0x73
} Opcode;

typedef enum {
  LOAD_LB = 0b000,
  LOAD_LH = 0b001,
  LOAD_LW = 0b010,
  LOAD_LBU = 0b100,
  LOAD_LHU = 0b101,
} LOAD;

typedef enum {
  MISC_MEM_FENCE = 0b000,
} MISC_MEM;

typedef enum {
  OP_IMM_ADDI = 0b000,
  OP_IMM_SLLI = 0b001,
  OP_IMM_SLTI = 0b010,
  OP_IMM_SLTIU = 0b011,
  OP_IMM_XORI = 0b100,
  OP_IMM_SRLI_OR_SRAI = 0b101,
  OP_IMM_ORI = 0b110,
  OP_IMM_ANDI = 0b111,

  OP_IMM_SRLI = 0b0000000,
  OP_IMM_SRAI = 0b0100000
} OP_IMM;

typedef enum {
  STORE_SB = 0b000,
  STORE_SH = 0b001,
  STORE_SW = 0b010,
} STORE;

#define OP_KEY(funct3, funct7) (((funct7) << 3) | (funct3))
typedef enum {
  OP_ADD = OP_KEY(0b000, 0b0000000),
  OP_MUL = OP_KEY(0b000, 0b0000001),
  OP_SUB = OP_KEY(0b000, 0b0100000),
  OP_SLL = OP_KEY(0b001, 0b0000000),
  OP_MULH = OP_KEY(0b001, 0b0000001),
  OP_SLT = OP_KEY(0b010, 0b0000000),
  OP_MULHSU = OP_KEY(0b010, 0b0000001),
  OP_SLTU = OP_KEY(0b011, 0b0000000),
  OP_MULHU = OP_KEY(0b011, 0b0000001),
  OP_XOR = OP_KEY(0b100, 0b0000000),
  OP_DIV = OP_KEY(0b100, 0b0000001),
  OP_SRL = OP_KEY(0b101, 0b0000000),
  OP_DIVU = OP_KEY(0b101, 0b0000001),
  OP_SRA = OP_KEY(0b101, 0b0100000),
  OP_OR = OP_KEY(0b110, 0b0000000),
  OP_REM = OP_KEY(0b110, 0b0000001),
  OP_AND = OP_KEY(0b111, 0b0000000),
  OP_REMU = OP_KEY(0b111, 0b0000001)
} OP;

typedef enum {
  BRANCH_BEQ = 0b000,
  BRANCH_BNE = 0b001,
  BRANCH_BLT = 0b100,
  BRANCH_BGE = 0b101,
  BRANCH_BLTU = 0b110,
  BRANCH_BGEU = 0b111,
} BRANCH;

typedef enum {
  SYSTEM_ECALL = 0x000,
  SYSTEM_EBREAK = 0x001,
} SYSTEM;

typedef struct {
  Opcode opcode : 7;
  u32 rd : 5;
  u32 funct3 : 3;
  u32 rs1 : 5;
  u32 rs2 : 5;
  u32 funct7 : 7;
} R_Type;

typedef struct {
  Opcode opcode : 7;
  u32 rd : 5;
  u32 funct3 : 3;
  u32 rs1 : 5;
  u32 imm : 12;
} I_Type;

typedef struct {
  Opcode opcode : 7;
  u32 imm_4_0 : 5;
  u32 funct3 : 3;
  u32 rs1 : 5;
  u32 rs2 : 5;
  u32 imm_11_5 : 7;
} S_Type;

typedef struct {
  Opcode opcode : 7;
  u32 imm_11 : 1;
  u32 imm_4_1 : 4;
  u32 funct3 : 3;
  u32 rs1 : 5;
  u32 rs2 : 5;
  u32 imm_10_5 : 6;
  u32 imm_12 : 1;
} B_Type;

typedef struct {
  Opcode opcode : 7;
  u32 rd : 5;
  u32 imm_31_12 : 20;
} U_Type;

typedef struct {
  Opcode opcode : 7;
  u32 rd : 5;
  u32 imm_19_12 : 8;
  u32 imm_11 : 1;
  u32 imm_10_1 : 10;
  u32 imm_20 : 1;
} J_Type;

typedef struct {
  union {
    u32 raw;
    Opcode opcode : 7;

    I_Type LOAD;
    I_Type MISC_MEM;
    I_Type OP_IMM;
    U_Type AUIPC;
    S_Type STORE;
    R_Type OP;
    U_Type LUI;
    B_Type BRANCH;
    I_Type JALR;
    J_Type JAL;
    I_Type SYSTEM;
  };
} Instruction;
