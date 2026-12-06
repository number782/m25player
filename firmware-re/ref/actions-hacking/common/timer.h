#ifndef ATJ_TIMER_H
#define ATJ_TIMER_H

#include "common.h"

/**
 * @brief precise time waiting, independent of the CPU speed
 * @details uses T0 timer instance
 */
void delay_us(uint32_t usecs);

/**
 * @brief coarse waiting routine, depends on CPU speed
 */
static inline void delay(uint32_t iterations)
{
    while (iterations--)
        __asm volatile ("nop");
}

#endif // ATJ_TIMER_H
