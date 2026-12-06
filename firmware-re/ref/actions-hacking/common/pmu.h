#ifndef ATJ_PMU_H
#define ATJ_PMU_H

#include "common.h"


#if SOC_FAMILY(SOC_VERSION) == SOC_FAMILY_ATJ225x

struct pmu_config {
    uint16_t vcc_voltage_mv;
    uint16_t vdd_voltage_mv;
};

#elif SOC_FAMILY(SOC_VERSION) == SOC_FAMILY_ATJ227x

struct pmu_config {
    uint16_t vcc_voltage_mv;
    uint16_t vdd_voltage_mv;
    uint16_t ddr_voltage_mv;
};

#endif

typedef struct pmu_config pmu_config_t;
extern const pmu_config_t pmu_default_config;

/**
 * @brief configures PMU
 */
void PMU_init(const pmu_config_t* config);

#endif // ATJ_PMU_H
