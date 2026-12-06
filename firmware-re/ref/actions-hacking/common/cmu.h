#ifndef ATJ_CMU_H
#define ATJ_CMU_H

#include "common.h"

#if SOC_FAMILY(SOC_VERSION) == SOC_FAMILY_ATJ225x

struct cmu_config {
    uint32_t core_pll_freq_hz;
    uint32_t cpu_freq_hz;
    uint32_t system_freq_hz;
    uint32_t peripheral_freq_hz;
};

#elif SOC_FAMILY(SOC_VERSION) == SOC_FAMILY_ATJ227x

struct cmu_config {
    uint32_t core_pll_freq_hz;
    uint32_t cpu_freq_hz;
    uint32_t system_freq_hz;
    uint32_t peripheral_freq_hz;
};

#endif

typedef struct cmu_config cmu_config_t;
extern const cmu_config_t cmu_default_config;

/**
 * @brief configures CMU
 */
void CMU_init(const cmu_config_t* config);

/**
 * @brief disables all clocks
 * @details which don't needed for BROM ADFU functioning
 */
void CMU_gate_unneeded(void);

/**
 * @brief gets Core PLL clock frequency
 */
uint32_t CMU_get_core_pll_frequency(void);

/**
 * @brief gets CPU core clock frequency
 */
uint32_t CMU_get_cpu_frequency(void);

/**
 * @brief gets AHB clock frequency
 */
uint32_t CMU_get_ahb_frequency(void);

/**
 * @brief gets APB clock frequency
 */
uint32_t CMU_get_apb_frequency(void);

#endif // ATJ_CMU_H
