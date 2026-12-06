#include "cmu.h"
#include "timer.h"

#define HOSC_FREQ (24000000)

#if SOC_FAMILY(SOC_VERSION) == SOC_FAMILY_ATJ225x

const cmu_config_t cmu_default_config = {
    .core_pll_freq_hz   = 288 * 1000 * 1000U,
    .cpu_freq_hz        = 288 * 1000 * 1000U,
    .system_freq_hz     = 144 * 1000 * 1000U,
    .peripheral_freq_hz =  48 * 1000 * 1000U,
};

void CMU_init(const cmu_config_t* config)
{
    uint32_t pll = config->core_pll_freq_hz / (HOSC_FREQ / 4);
    if (pll > 0x3f)
        pll = 0x3f;
    if (pll < 2)
        pll = 2;
    uint32_t real_pll_freq = pll * (HOSC_FREQ / 4);

    uint32_t cpu_div = real_pll_freq / config->cpu_freq_hz;
    if (cpu_div > 0)
        cpu_div--;
    if (cpu_div > 3)
        cpu_div = 3;

    uint32_t sys_div = real_pll_freq
                            / (cpu_div + 1)
                            / config->system_freq_hz;
    if (sys_div > 0)
        sys_div--;
    if (sys_div > 3)
        sys_div = 3;

    uint32_t peri_div = real_pll_freq
                            / (cpu_div + 1)
                            / (sys_div + 1)
                            / config->peripheral_freq_hz;
    if (peri_div < 2)
        peri_div = 1;
    else if (peri_div > 15)
        peri_div = 15;
    else
        peri_div--;

    REG32(CMU_BUSCLK) = (REG32(CMU_BUSCLK) & 0xfffff001u)
        | (cpu_div << 2) | (sys_div << 4) | (peri_div << 8) | (2u << 6);
    REG32(CMU_COREPLL) = 0xc0 + pll;

    delay(10000);
}

void CMU_gate_unneeded(void)
{
    /* TODO: */
}

uint32_t CMU_get_core_pll_frequency(void)
{
    /* FIXME: doesn't take into account mux in busclk */
    return (REG32(CMU_COREPLL) & 0x3f) * 6000000;
}

uint32_t CMU_get_cpu_frequency(void)
{
    uint32_t core = CMU_get_core_pll_frequency();
    uint32_t busclk = REG32(CMU_BUSCLK);
    uint32_t cdiv = ((busclk >> 2) & 3) + 1;

    return core / cdiv;
}

uint32_t CMU_get_ahb_frequency(void)
{
    uint32_t core = CMU_get_core_pll_frequency();
    uint32_t busclk = REG32(CMU_BUSCLK);
    uint32_t cdiv = ((busclk >> 2) & 3) + 1;
    uint32_t sdiv = ((busclk >> 4) & 3) + 1;

    return core / (cdiv * sdiv);
}

uint32_t CMU_get_apb_frequency(void)
{
    uint32_t core = CMU_get_core_pll_frequency();
    uint32_t busclk = REG32(CMU_BUSCLK);
    uint32_t cdiv = ((busclk >> 2) & 3) + 1;
    uint32_t sdiv = ((busclk >> 4) & 3) + 1;
    uint32_t pdiv = ((busclk >> 8) & 0xf) + 1;
    if (pdiv == 1)
        pdiv = 2;

    return core / (cdiv * sdiv * pdiv);
}

#elif SOC_FAMILY(SOC_VERSION) == SOC_FAMILY_ATJ227x

#if SOC_VERSION == ATJ2273S
#define AHB_DIV_SHIFT 6
#define APB_DIV_SHIFT 8
#else
#define AHB_DIV_SHIFT 8
#define APB_DIV_SHIFT 12
#endif

const cmu_config_t cmu_default_config = {
    .core_pll_freq_hz   =  300 * 1000 * 1000U,
    .cpu_freq_hz        =  300 * 1000 * 1000U,
    .system_freq_hz     =  150 * 1000 * 1000U,
    .peripheral_freq_hz =   50 * 1000 * 1000U,
};

void CMU_init(const cmu_config_t* config)
{
    uint32_t pll = config->core_pll_freq_hz / (HOSC_FREQ / 4);
    if (pll > 0xff) /* max physically reliable is about 0x70 */
        pll = 0xff;
    if (pll < 2)
        pll = 2;
    uint32_t real_pll_freq = pll * (HOSC_FREQ / 4);

    uint32_t cpu_div = real_pll_freq / config->cpu_freq_hz;
    if (cpu_div > 0)
        cpu_div--;
    if (cpu_div > 3)
        cpu_div = 3;

    uint32_t sys_div = real_pll_freq
                            / (cpu_div + 1)
                            / config->system_freq_hz;
    if (sys_div > 0)
        sys_div--;
    if (sys_div > 3)
        sys_div = 3;

    uint32_t peri_div = real_pll_freq
                            / (cpu_div + 1)
                            / (sys_div + 1)
                            / config->peripheral_freq_hz;
    if (peri_div < 2)
        peri_div = 1;
    else if (peri_div > 15)
        peri_div = 15;
    else
        peri_div--;

    REG32(CMU_BUSCLK) = (REG32(CMU_BUSCLK) & 0xffff0000u)
        | (cpu_div << 4) | (sys_div << AHB_DIV_SHIFT)
        | (peri_div << APB_DIV_SHIFT) | (2u << 0);

    // BIT(12) kept - optional NAND clk gate
    REG32(CMU_COREPLL) = (REG32(CMU_COREPLL) & 0x1000) | 0x2300 | pll;

    delay(500);
}

void CMU_gate_unneeded(void)
{
    /* Keep enabled OTG:BIT(27), USB:BIT(13), IRAM2:BIT(0)
     * to make ADFU happy on return.
     *
     * IRAM:BIT(4) because executing from it.
     */
    REG32(CMU_DEVCLKEN) = BIT(27) | BIT(13) | BIT(4) | BIT(0);
    /* It might be worth to enable bit 24 (unknown) as it is enabled also for any peripheral in mfp.bin */
    REG32(CMU_DEVCLKEN) |= BIT(24);
    REG32(CMU_DEVCLKEN1) = 0x0;
}

uint32_t CMU_get_core_pll_frequency(void)
{
    /* FIXME: doesn't take into account mux in busclk */
    return (REG32(CMU_COREPLL) & 0x7f) * 6000000;
}

uint32_t CMU_get_cpu_frequency(void)
{
    uint32_t core = CMU_get_core_pll_frequency();
    uint32_t busclk = REG32(CMU_BUSCLK);
    uint32_t cdiv = ((busclk >> 4) & 3) + 1;

    return core / cdiv;
}

uint32_t CMU_get_ahb_frequency(void)
{
    uint32_t core = CMU_get_core_pll_frequency();
    uint32_t busclk = REG32(CMU_BUSCLK);
    uint32_t cdiv = ((busclk >> 4) & 3) + 1;
    uint32_t sdiv = ((busclk >> AHB_DIV_SHIFT) & 3) + 1;

    return core / (cdiv * sdiv);
}

uint32_t CMU_get_apb_frequency(void)
{
    uint32_t core = CMU_get_core_pll_frequency();
    uint32_t busclk = REG32(CMU_BUSCLK);
    uint32_t cdiv = ((busclk >> 4) & 3) + 1;
    uint32_t sdiv = ((busclk >> AHB_DIV_SHIFT) & 3) + 1;
    uint32_t pdiv = ((busclk >> APB_DIV_SHIFT) & 0xf) + 1;
    if (pdiv == 1)
        pdiv = 2;

    return core / (cdiv * sdiv * pdiv);
}

#endif
