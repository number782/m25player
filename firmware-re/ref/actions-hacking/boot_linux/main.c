#include "pmu.h"
#include "cmu.h"
#include "uart.h"
#include "timer.h"
#include "brom.h"
#include "dram.h"
#include "mips24k.h"

extern void target_flush_caches(void);

#define __maybe_unused __attribute__((unused))

static void __maybe_unused
dump_data(const uint8_t *data, uint32_t size, uint32_t split_after)
{
    uint32_t nl_mask = split_after - 1;

    for (uint32_t i = 0; i < size; i++) {
        UART1_put_hex8(data[i]);
        if ((i & nl_mask) == nl_mask) {
            UART1_puts("\r\n");
        }
    }
}

typedef void (*kernel_entry_fp)(uint32_t arg0, uint32_t arg1, uint32_t arg2, uint32_t arg3);
static const kernel_entry_fp __maybe_unused
    kernel_entry = (kernel_entry_fp)0x80100000;
static uint32_t *__maybe_unused
    kernel_entry_as_data = (uint32_t *)0x80100000;

// 288/144/72/96  - 14.9 fps default, reliable (4+hrs) even on 1.6V VDD
// 288/144/72/96/1.80 - 15.1 fps (CL3 0xb0b) 64k page (not enough mem for udev) seems that it has a little benefit
// 300/150/75/100 - 16.3 fps reliable(2+hrs) on 1.7V VDD
// 318 on 1.8V - fault paging
// 324 on 1.8V - fault paging
// 324/162/81/108 - 17.7 fps on 1.9V VDD (CL2 0xa0a) looks stable 1.5hrs
// 330/165/83/110 - 18.5 fps
// 360/180/90/90  - 16.9 fps
// 366/183/92/92  - 17.4 fps
// 372/186/93/93  - 17.7 fps
// 360/180/60/120/2.05 - 20.4 fps (CL3 0xb0b) relatively stable
// 378/189/63/126/2.05 - ? fps (CL3 0xb0b) - no boot
// 378/189/63/126/2.05 - ? fps (CL3 0xb0d) - no boot
// 342/171/86/114/2.00 - ? fps (CL3 0xb0b) - no boot
// 342/171/57/114/2.00 - 19.4 fps (CL3 0xb0b)
// 342/171/57/114/2.00 - 19.4 fps (CL2 0xb0b) looks stable 45 mins
// 342/171/57/114/1.80 - 19.4 fps (CL3 0xb0b) looks stable too 30 mins
// 342/171/57/114/1.80 - 19.8 fps -//- RFSH doubled
// 342/171/57/114/1.80 - 31.56 fps (0x33 0xb0c 0xb0db9394 0x6b6) unstable
// 360/120/60/90/2.05  - 28.37 fps (0x33 0xb0c 0xb0db9394 0x6b6) !!!stable
// 360/120/60/120/2.05 - 32.93 fps (0x33 0xb0c 0xb0db9394 0x6b6) unstable
// 342/171/57/114/2.05 -       fps (0x33 0xb0c 0xb0db9394 0x6b6) unstable
// 324/162/81/108/1.80 - 25.90 fps (0x33 0xb0c 0xb0db9394 0x6b6) stable
// 324/162/81/108/1.80 - 25.99 fps (0x33 0xa0a 0xb0db9394 0x6b6) ?
// 324/162/81/108/1.80 - 26.51 fps (0x33 0xa0a 0x90519194 0x6b6) ?
// 360/180/60/120/2.05 - 29.71 fps (0x33 0xa0a 0x90519194 0x6b6) unstable, stabler when charged
// 360/180/90/120/2.05 - 29.71 fps (0x33 0xa0a 0x90519194 0x6b6) unstable, stabler when charged
// 360/120/60/120/2.05 - 29.22 fps (0x33 0xa0a 0x90519194 0x6b6) unstable
// 360/120/60/120/2.05 - 29.22 fps (0x33 0xb0c 0x90519194 0x6b6) ?
// 360/180/60/120/2.05 - 29.00 fps (0x33 0xb0c 0xb0db9394 0x1d4) looks stable
// 360/180/60/120/1.95 - 29.04 fps (0x33 0xb0c 0xb0db9394 0x1d4) looks stable 3hrs, stuck when discharged
// 360/180/60/120/1.85 -       fps (0x33 0xb0c 0xb0db9394 0x1d4) unstable
// 360/180/60/120/1.90 -       fps (0x33 0xb0c 0xb0db9394 0x1d4) not boot


#if SOC_VERSION == ATJ2259C && 1

// best overclock: CLK:360/180/60/120 VDD:1.95 SDRAM:0x33/0xb0c/0x90519194/0x6b6

const cmu_config_t cmu_overclock_config = {
    .core_pll_freq_hz   = 360 * 1000 * 1000U,
    .cpu_freq_hz        = 360 * 1000 * 1000U,
    .system_freq_hz     = 180 * 1000 * 1000U,
    .peripheral_freq_hz =  60 * 1000 * 1000U,
};

const pmu_config_t pmu_overclock_config = {
    .vcc_voltage_mv = 3300,
    .vdd_voltage_mv = 1950,
};
# define DRAM_CLK 120
#elif SOC_VERSION == ATJ2273S
#if 1
const cmu_config_t cmu_overclock_config = {
    .core_pll_freq_hz   = 516 * 1000 * 1000U,
    .cpu_freq_hz        = 516 * 1000 * 1000U,
    .system_freq_hz     = 129 * 1000 * 1000U,
    .peripheral_freq_hz =  65 * 1000 * 1000U,
};

const pmu_config_t pmu_overclock_config = {
    .vcc_voltage_mv = 3300,
    .vdd_voltage_mv = 1600,
    .ddr_voltage_mv = 2500,
};
# define DRAM_CLK 180
#else
const cmu_config_t cmu_overclock_config = {
    .core_pll_freq_hz   = 360 * 1000 * 1000U,
    .cpu_freq_hz        = 360 * 1000 * 1000U,
    .system_freq_hz     = 120 * 1000 * 1000U,
    .peripheral_freq_hz =  60 * 1000 * 1000U,
};

const pmu_config_t pmu_overclock_config = {
    .vcc_voltage_mv = 3300,
    .vdd_voltage_mv = 1300,
    .ddr_voltage_mv = 2500,
};
# define DRAM_CLK 168
#endif
#else
# define cmu_overclock_config cmu_default_config
# define pmu_overclock_config pmu_default_config
# if SOC_VERSION == ATJ2259C
#  define DRAM_CLK 96
# elif SOC_VERSION == ATJ2273S
#  define DRAM_CLK 168
# elif SOC_VERSION == ATJ2273C
#  define DRAM_CLK 156
# else
#  error "Unknown SoC"
# endif
#endif

static void __maybe_unused step1(void)
{
    UART1_puts("Step 1: enable DRAM\r\n");

    dram_init(DRAM_CLK);
    target_flush_caches();

    uint32_t cap = dram_get_capacity();
    UART1_puts("DRAM capacity: ");
    UART1_put_dec(cap / 1024 / 1024);
    UART1_puts("MiB\r\n");

    UART1_puts("Step 1.5: go to BROM ADFU for kernel uploading ...\r\n");
}

static void __maybe_unused step2(void)
{
    UART1_puts("Step 2: launch the kernel\r\n");
    COP0_enable_dsp(); /* This allows execute kernel, built with -mdsp enabled */
    target_flush_caches();

#if SOC_VERSION == ATJ2259C
    // increase DMA4,5 priority to access DRAM, disparage DMAs6,7
    UART1_puts("Tune DRAM access priority\r\n");
    REG32(SDR_CTL) = (REG32(SDR_CTL) & 0xffff8fff) | 0x5000;
    // PWM freq source to HOSC/8 selected.
    UART1_puts("Change Backlight PWM clock source to HOSC/8\r\n");
    REG32(CMU_FMCLK) = (REG32(CMU_FMCLK) & 0xffffffc3) | BIT(5) | BIT(4);
#endif

#if SOC_VERSION == ATJ2273C || SOC_VERSION == ATJ2273S
    // reparent PWM1 to HOSC for proper pwm working in linux
    UART1_puts("Reparenting PWM1 to HOSC\r\n");
    REG32(CMU_PWM1CLK) = 0x1010;
#endif

    UART1_puts("Jumping to the kernel\r\n");
    delay(20000);
    kernel_entry(0, 0, 0, 0);
    UART1_puts("Unexpected return from the kernel\r\n");
}

int main(void)
{
    PMU_init(&pmu_overclock_config);
    CMU_init(&cmu_overclock_config);

#if STEP == 1
    CMU_gate_unneeded();
    UART1_setup(115200);
#endif

#if STEP == 1
    step1();
#endif

#if STEP == 2
    step2();
#endif

    /* let's take some time finishing UART transfer */
    delay(20000);

    BROM_enter_ADFU();
    return 0;
}
