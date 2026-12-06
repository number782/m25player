/*
 * Power the unit OFF from a payload.
 *
 * The reference is the tail of ref/actions_flash/payload_arm/adfus.c, which is what
 * the stock flow does when an ADFU session ends normally:
 *
 *     while (MEM4(PMU_BASE + 0x28) & 1 << 30);   // wait for the PMU to be ready
 *     MEM4(PMU_BASE + 0x20) &= ~2;
 *     DELAY(0x8000)
 *     MEM4(PMU_BASE + 0x20) &= ~1;               // drop the rail
 *
 * adfus skips this when RTC+0x1c bit 0x10 is set (the "keep the unit alive" flag
 * a fwsc driver session leaves behind), which is why the power button appears dead.
 * Nothing here touches flash, NAND, or storage.
 */

#include <stdint.h>

#define MEM4(a) (*(volatile uint32_t *)(a))

#define PMU_BASE  0xc0010000u
#define RTC_BASE  0xc0030000u

static void delay(unsigned n)
{
	do __asm__ __volatile__(""); while (--n);
}

void *entry_main(void)
{
	static uint32_t hdr[2];
	unsigned i;

	hdr[0] = 0x124008;
	hdr[1] = 0x8;
	MEM4(0x124008) = 0x504f4646u;	/* "POFF" */

	/* clear the "stay alive" bit the fwsc path sets (bit 4 of RTC+0x1c) --
	 * best effort: the register may be read-only on this part */
	MEM4(RTC_BASE + 0x1c) = MEM4(RTC_BASE + 0x1c) & ~0x2eu;

	for (i = 0; i < 0x100000; i++)
		if (!(MEM4(PMU_BASE + 0x28) & (1u << 30)))
			break;

	MEM4(PMU_BASE + 0x20) &= ~2u;
	delay(0x8000);
	MEM4(PMU_BASE + 0x20) &= ~1u;

	/* if we are still alive the rail did not drop; keep the watchdog fed so the
	 * unit does not reset, and let the caller read the PMU state back */
	for (i = 0; i < 0x1000; i++)
		MEM4(RTC_BASE + 0x1c) |= 1;

	MEM4(0x12400c) = MEM4(PMU_BASE + 0x20);
	MEM4(0x124010) = MEM4(PMU_BASE + 0x28);
	return hdr;
}
