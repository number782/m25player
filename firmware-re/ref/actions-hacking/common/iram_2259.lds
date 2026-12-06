OUTPUT_ARCH(mips)
ENTRY(start)

/*
 * The ATJ2259C have 32k+ of IRAM region
 * but parts of it can be reused by BROM routines
 * in order to prevent overwriting contents by BROM code
 * and leave a chance to reuse any BROM driver from our code
 * only largest unused are is used here.
 *
 * IRAM occupation areas:
 * b4040000-b40403ff - occupied by loaded One sector loader (1kb)
 * b4040400-b4041bff - occupied by one of storage drivers: NAND/SD/SPI (6kb)
 * b4041c00-b4042bff - unused (4kb)
 * b4042c00-b4043bff - occupied by boot routine NAND > SPI > SD > I2C1 (4kb)
 * b4043c00-b40443ff - occupied by I2C storage driver (2kb)
 * B4044400-B40469FF - unused? (9.5kb)
 * b4046a00-b40489ff - occupied by ADFU (8kb)
 * b4048a00-         - unused, size is TBD
 */
MEMORY
{
	IRAM      (xrw)  : ORIGIN = 0xb4044400,   LENGTH = 9728
}

SECTIONS
{
	.text : ALIGN(4)
	{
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
