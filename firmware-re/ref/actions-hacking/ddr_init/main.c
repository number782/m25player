#include "pmu.h"
#include "cmu.h"
#include "brom.h"
#include "uart.h"
#include "dram.h"
#include "timer.h"

extern void target_flush_caches(void);

volatile uint32_t * const mem_base = (uint32_t*)(uintptr_t)0x80000000; // cacheable
//volatile uint32_t * const mem_base = (uint32_t*)(uintptr_t)0xA0000000; // noncacheable

static void step_write_pattern(uint32_t capacity)
{
    volatile uint32_t *pos, *end = mem_base + capacity / sizeof(uint32_t);

    for (pos = mem_base; pos < end; pos+=4)
    {
        pos[0] = (uintptr_t)pos;
        pos[1] = (uintptr_t)pos+4;
        pos[2] = (uintptr_t)pos+8;
        pos[3] = (uintptr_t)pos+12;
    }
}

static volatile uint32_t* step_check_pattern(uint32_t capacity)
{
    volatile uint32_t *pos, *end = mem_base + capacity / sizeof(uint32_t);

    for (pos = mem_base; pos < end;)
    {
        uint32_t p0,p1,p2,p3;
        p0 = pos[0];
        p1 = pos[1];
        p2 = pos[2];
        p3 = pos[3];
        if (p0 != (uintptr_t)(pos++))
            return pos-1;
        if (p1 != (uintptr_t)(pos++))
            return pos-1;
        if (p2 != (uintptr_t)(pos++))
            return pos-1;
        if (p3 != (uintptr_t)(pos++))
            return pos-1;
    }
    return pos;
}

#if 0
// step_write_pattern cache 21(11.5) insn per byte
// step_write_pattern mem   31(14)   insn per byte
// step_read_pattern  cache 21(7.75) insn per byte
// step_read_pattern  mem   31(17)   insn per byte
// step_check_pattern cache 27(20)   insn per byte
// step_check_pattern mem   37(21)   insn per byte

static void step_read_pattern(uint32_t capacity)
{
    volatile uint32_t *pos, *end = mem_base + capacity / sizeof(uint32_t);

    for (pos = mem_base; pos < end; pos+=4)
    {
        (void) pos[0];
        (void) pos[1];
        (void) pos[2];
        (void) pos[3];
    }
}
#endif

static void sdram_test_full(uint32_t capacity)
{
    volatile uint32_t *pos, *end = mem_base + capacity / sizeof(uint32_t);

    UART1_puts("Writing patterns to memory ...\r\n");
    step_write_pattern(capacity);

    UART1_puts("Checking patterns ...\r\n");
    pos = step_check_pattern(capacity);
    if (pos != end)
    {
        UART1_puts("Memory failure at addr:0x");
        UART1_put_hex32((uintptr_t)pos);
        UART1_puts(" = 0x");
        UART1_put_hex32(*pos);
        UART1_puts("\r\n");
    }
    else
    {
        UART1_puts("Memory OK\r\n");
    }
}

int main(void)
{
    PMU_init(&pmu_default_config);
    CMU_init(&cmu_default_config);
    CMU_gate_unneeded();
    UART1_setup(115200);

    UART1_puts("PMU,CMU,UART OK, if you see that\r\n");

#if SOC_VERSION == ATJ2259C
    dram_init(96);
#elif SOC_VERSION == ATJ2273C
    dram_init(156); // 156 default, 204 seems max stable, 216(last preset) not works
#elif SOC_VERSION == ATJ2273S
    dram_init(192); // 168 default, 192 seems max stable, 216 last preset
#endif
    target_flush_caches();

    uint32_t cap = dram_get_capacity();
    UART1_puts("DRAM capacity: ");
    UART1_put_dec(cap / 1024 / 1024);
    UART1_puts("MiB\r\n");

    sdram_test_full(cap);

    UART1_puts("Going back to ADFU\r\n");
    /* let's take some time finishing UART transfer */
    delay(20000);

    BROM_enter_ADFU();
    return 0;
}
