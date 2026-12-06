OUTPUT_ARCH(mips)
ENTRY(start)

MEMORY
{
	IRAM      (xrw)  : ORIGIN = 0xb4060800,   LENGTH = 10K
}

SECTIONS
{
	.text : ALIGN(4)
	{
		__start = .;
		KEEP(*(.init.text*))
		*(.text*)
	} > IRAM

	.data : ALIGN(4)
	{
		*(.rodata*)
		*(.data*)
	} > IRAM

	.bss :
	{
		. = ALIGN(4);
		bssbegin = .;
		*(.sbss*)
		*(.bss*)
		*(COMMON)
		*(.scommon*)
		. = ALIGN(4);
		bssend = .;
	} > IRAM

	.discard(NOLOAD):
	{
		*(.MIPS.abiflags)
	}

	stackend = ABSOLUTE(ORIGIN(IRAM) + LENGTH(IRAM));
}
