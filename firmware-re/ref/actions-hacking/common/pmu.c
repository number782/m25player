#include "pmu.h"
#include "timer.h"

#if SOC_FAMILY(SOC_VERSION) == SOC_FAMILY_ATJ225x

const pmu_config_t pmu_default_config = {
    .vcc_voltage_mv = 3300,
    .vdd_voltage_mv = 1800,
};


void PMU_init(const pmu_config_t* config)
{
    uint32_t vcc = (config->vcc_voltage_mv - 2600) / 100;
    uint32_t vdd = (config->vdd_voltage_mv - 1300) / 50;
    if (vcc > 7)
        vcc = 7;  /* typical default, 3.3V also maximal */
    if (vdd > 15)
        vdd = 10; /* typical default, 1.8V */

    REG32(PMU_CTL) = (REG32(PMU_CTL) & 0x88fffffeu)
                     | (vcc << 28)
                     | (vdd / 2 << 24)
                     | ((vdd & 1) << 2);

    /* there's no delay in vendor's code, added for reliability */
    delay(1000);
}

#elif SOC_FAMILY(SOC_VERSION) == SOC_FAMILY_ATJ227x

const pmu_config_t pmu_default_config = {
    .vcc_voltage_mv = 3300,
    .vdd_voltage_mv = 1200,
    .ddr_voltage_mv = 2500,
};

static const uint8_t ddr_voltage_map[] =
{
    [0]  = 0,  /* 1.40 */
    [1]  = 1,  /* 1.45 */
    [2]  = 1,  /* 1.50 */
    [3]  = 2,  /* 1.55 */
    [4]  = 3,  /* 1.60 */
    [5]  = 4,  /* 1.65 */
    [6]  = 4,  /* 1.70 */
    [7]  = 5,  /* 1.75 */
    [8]  = 5,  /* 1.80 */
    [9]  = 6,  /* 1.85 */
    [10] = 7,  /* 1.90 */
    [11] = 8,  /* 1.95 */
    [12] = 8,  /* 2.00 */
    [13] = 9,  /* 2.05 */
    [14] = 9,  /* 2.10 */
    [15] = 10, /* 2.15 */
    [16] = 10, /* 2.20 */
    [17] = 11, /* 2.25 */
    [18] = 11, /* 2.30 */
    [19] = 12, /* 2.35 */
    [20] = 12, /* 2.40 */
    [21] = 13, /* 2.45 */
    [22] = 13, /* 2.50 */
    [23] = 14, /* 2.55 */
    [24] = 14, /* 2.60 */
    [25] = 15, /* 2.65 */
};

void PMU_init(const pmu_config_t* config)
{
    uint32_t vcc = (config->vcc_voltage_mv - 2600) / 100;
    uint32_t vdd = (config->vdd_voltage_mv -  900) / 50;
    uint32_t ddr = (config->ddr_voltage_mv - 1400) / 50;
    if (vcc > 7)
        vcc = 7;  /* typical default, 3.3V also maximal */
    if (vdd > 15)
        vdd = 6; /* typical default, 1.2V */
    if (ddr > 26)
        ddr = 22; /* typical default, 2.5V */
    ddr = ddr_voltage_map[ddr];

    REG32(PMU_CTL2) = (REG32(PMU_CTL2) & 0x807ff0ff)
                        | (vcc << 28)
                        | (vdd << 24)
                        | (config->ddr_voltage_mv > 0 ? BIT(23) : 0)
                        | (ddr << 8);
    REG32(PMU_CTL1) |= BIT(31) | BIT(23);

    /* there's no delay in vendor's code, added for reliability */
    delay(1000);
}

#endif
