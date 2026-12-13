.section .text.init
.global _start
.global _halt

_start:
  # Initialize global pointer
  .option push
  .option norelax
  la gp, __global_pointer$
  .option pop

  # Initialize stack (16-byte aligned)
  la sp, _stack_top
  andi sp, sp, -16

  # Copy .data from ROM to RAM
  la t0, _data_load
  la t1, _data_start
  la t2, _data_end

.data_copy:
  bgeu t1, t2, .bss_init
  lw t3, 0(t0)
  sw t3, 0(t1)
  addi t0, t0, 4
  addi t1, t1, 4
  j .data_copy

  # Zero-initialize .bss
.bss_init:
  la t0, _bss_start
  la t1, _bss_end

.bss_clear:
  bgeu t0, t1, .runtime_start
  sw zero, 0(t0)
  addi t0, t0, 4
  j .bss_clear

  # Enter C application
.runtime_start:
  call main

  # Halt when main returns
_halt:
  ebreak
  j _halt
