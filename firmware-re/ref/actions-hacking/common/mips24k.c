#include "mips24k.h"
#include "timer.h"
#include "cmu.h"

/* ATJ2273C has MIPS24KC core with 2 perf counters
 * see Programming the MIPS32® 24K® Core Family
 */
void COP0_perfcnt_start(uint32_t cnt0, uint32_t cnt1)
{
    /* count cycles */
    const uint32_t perf0ctl = 0x8000000f | (cnt0 << 5);
    const uint32_t perf1ctl = 0x0000000f | (cnt1 << 5);

    asm volatile (
        ".set noreorder;"
        "mtc0 %0, $25, 0;"
        "ehb;"
        "la $v1, 1f;"
        "jr.hb $v1;"
        "nop;"
        "1:;"
        "mtc0 %1, $25, 2;"
        "ehb;"
        "la $v1, 2f;"
        "jr.hb $v1;"
        "nop;"
        "2:;"
        "mtc0 $0, $25, 1;"
        "ehb;"
        "la $v1, 3f;"
        "jr.hb $v1;"
        "nop;"
        "3:;"
        "mtc0 $0, $25, 3;"
        "ehb;"
        "la $v1, 4f;"
        "jr.hb $v1;"
        "nop;"
        "4:;"
        :
        : "r"(perf0ctl), "r"(perf1ctl)
        : "v1"
    );
}

void COP0_perfcnt_get(uint32_t *cnt0, uint32_t *cnt1)
{
    uint32_t c0, c1;

    asm volatile (
        "mfc0 %0, $25, 1;"
        "ssnop;"
        "mfc0 %1, $25, 3;"
        "ssnop;"
        : "=r"(c0), "=r"(c1)
        :
        :
    );

    if (cnt0)
        *cnt0 = c0;
    if (cnt1)
        *cnt1 = c1;
}

void COP0_perfcnt_stop(void)
{
    asm volatile (
        ".set noreorder;"
        "mtc0 $0, $25, 0;"
        "ehb;"
        "la $v1, 1f;"
        "jr.hb $v1;"
        "nop;"
        "1:;"
        "mtc0 $0, $25, 2;"
        "ehb;"
        "la $v1, 2f;"
        "jr.hb $v1;"
        "nop;"
        "2:;"
        :
        :
        : "v1"
    );
}

/* Coprocessor 0 Count working on a half CPU clock: CCRes=2 */
uint32_t COP0_counter_get_rate(void)
{
    uint32_t ret;

    asm volatile ("rdhwr %0, $3;" : "=r"(ret) : : );

    return CMU_get_cpu_frequency() / ret;
}

void COP0_counter_start(void)
{
    /* Clear Cause.DC field (bit 27) */
    asm volatile (
        ".set noreorder;"
        "mfc0 $v0, $13, 0;"
        "ssnop;"
        "ins $v0, $0, 27, 1;"
        "mtc0 $v0, $13, 0;"
        "ehb;"
        "la $v1, 1f;"
        "jr.hb $v1;"
        "nop;"
        "1:;"
        "mtc0 $0, $9, 0;"
        "ehb;"
        "la $v1, 2f;"
        "jr.hb $v1;"
        "nop;"
        "2:;"
        :
        :
        : "v0", "v1"
    );
}

uint32_t COP0_counter_get(void)
{
    uint32_t ret;

    asm volatile ("rdhwr %0, $2;" : "=r"(ret) : : );

    return ret;
}

void COP0_counter_stop(void)
{
    /* Set Cause.DC field (bit 27) */
    asm volatile (
        ".set noreorder;"
        "mfc0 $v0, $13, 0;"
        "ssnop;"
        "lui $v1, 0x0800;"
        "or $v0, $v1;"
        "mtc0 $v0, $13, 0;"
        "ehb;"
        "la $v1, 1f;"
        "jr.hb $v1;"
        "nop;"
        "1:;"
        :
        :
        : "v0", "v1"
    );
}


void COP0_enable_dsp(void)
{
    asm volatile (
        ".set noreorder;"
        "mfc0 $v0, $12, 0;"
        "ssnop;"
        "lui $v1, 0x0100;"
        "or $v0, $v1;"
        "mtc0 $v0, $12, 0;"
        "ehb;"
        "la $v1, 1f;"
        "jr.hb $v1;"
        "nop;"
        "1:;"
        :
        :
        : "v0", "v1"
    );
}

void COP0_enable_corextend(void)
{
    asm volatile (
        ".set noreorder;"
        "mfc0 $v0, $12, 0;"
        "ssnop;"
        "lui $v1, 0x0002;"
        "or $v0, $v1;"
        "mtc0 $v0, $12, 0;"
        "ehb;"
        "la $v1, 1f;"
        "jr.hb $v1;"
        "nop;"
        "1:;"
        :
        :
        : "v0", "v1"
    );
}
