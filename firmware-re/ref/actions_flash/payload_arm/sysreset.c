/*
 * Force a full SoC reset (NVIC AIRCR.SYSRESETREQ).
 *
 * Why this exists: while a payload is resident (adfus stub, fwsc driver, ...) the
 * CPU keeps feeding the watchdog and the PMU never powers down, so the unit cannot
 * be switched off with the power button -- it just re-enters the same state. This
 * payload makes the core request a real system reset, after which the boot ROM runs
 * its normal decision chain (parallel NAND boot -> firmware).
 *
 * Read-only with respect to flash: it touches no NAND register and no storage.
 *
 * AIRCR = 0xE000ED0C, VECTKEY = 0x05FA << 16, SYSRESETREQ = 1 << 2.
 */

#include <stdint.h>

#define MEM4(a) (*(volatile uint32_t *)(a))

void *entry_main(void)
{
	static uint32_t hdr[2];

	/* acknowledge/report before the reset in case it is delayed */
	hdr[0] = 0x124008;
	hdr[1] = 0x10;
	MEM4(0x124008) = 0x5253;          /* "SR" */

	/* make sure the reset is not masked */
	MEM4(0xe000ed24) &= ~(1u << 16);  /* SHCSR.MEMFAULTENA etc. left alone */

	__asm__ __volatile__("dsb\n\tisb" ::: "memory");

	MEM4(0xe000ed0c) = 0x05fa0004u;   /* VECTKEY | SYSRESETREQ */

	/* only reached if the request was ignored */
	MEM4(0xe000ed0c) = 0x05fa0004u;
	for (;;)
		__asm__ __volatile__("");

	return hdr;
}
