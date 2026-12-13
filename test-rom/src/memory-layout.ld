ENTRY(_start)

MEMORY
{
  ROM (rx)  : ORIGIN = 0x00000000, LENGTH = 2048M
  RAM (rwx) : ORIGIN = ORIGIN(ROM) + LENGTH(ROM), LENGTH = 512M
}

SECTIONS
{
  /* ROM */

  .text : ALIGN(4)
  {
    KEEP(*(.text.init))
    *(.text*)
  } > ROM

  .rodata : ALIGN(4)
  {
    *(.rodata*)
    *(.srodata*)
  } > ROM

  /* RAM */

  .data : ALIGN(4)
  {
    _data_start = .;

    *(.data*)
    *(.sdata*)

    . = ALIGN(4);
    _data_end = .;
  } > RAM AT > ROM

  _data_load = LOADADDR(.data);

  /* Global pointer: center of small-data address window */

  PROVIDE(__global_pointer$ = _data_start + 0x800);

  .bss (NOLOAD) : ALIGN(4)
  {
    _bss_start = .;

    *(.sbss*)
    *(.bss*)
    *(COMMON)

    . = ALIGN(4);
    _bss_end = .;
  } > RAM

  /* Memory boundaries */

  _ram_start = ORIGIN(RAM);
  _ram_end = ORIGIN(RAM) + LENGTH(RAM) - 1;

  _stack_top = _ram_end + 1;
  _stack_bottom = _bss_end;

  /DISCARD/ :
  {
    *(.comment*)
    *(.note*)
    *(.eh_frame*)
  }
}