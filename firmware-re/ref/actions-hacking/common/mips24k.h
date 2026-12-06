#ifndef ATJ_MIPS24K_H
#define ATJ_MIPS24K_H

#include "common.h"

/* Cop0 Counter */

/**
 * @brief get counting rate of the counter
 * @return the rate in Hz
 */
uint32_t COP0_counter_get_rate(void);

/**
 * @brief starts counting and resets counter to zero
 */
void COP0_counter_start(void);

/**
 * @brief gets current value of the counter
 * @return current counter value
 */
uint32_t COP0_counter_get(void);

/**
 * @brief stops the counter
 */
void COP0_counter_stop(void);



/* Cop0 PerfCnt counters */

/* NB: ATJ2273C has MIPS24KC core with 2 perf counters
 * TODO: figure out ATJ2259C and ATJ2273S MIPS core features
 */

/**
 * @brief starts counting performance events
 * @param cnt0 which event to count on counter 0
 * @param cnt1 which event to count on counter 1
 * @details counters are started in sequence
 *  then values resetted in sequence
 *  which can affect results a bit
 */
void COP0_perfcnt_start(uint32_t cnt0, uint32_t cnt1);

/**
 * @brief gets current values of performance events collected
 * @param[out] cnt0 counter 0 events
 * @param[out] cnt1 counter 1 events
 */
void COP0_perfcnt_get(uint32_t *cnt0, uint32_t *cnt1);

/**
 * @brief stops the performance counters
 */
void COP0_perfcnt_stop(void);

/**
 * @brief enables DSP extension
 * @details does not check presence of DSP
 */
void COP0_enable_dsp(void);

/**
 * @brief enables CorExtend
 * @details does not check presence of CorExtend
 */
void COP0_enable_corextend(void);

#endif // ATJ_MIPS24K_H
