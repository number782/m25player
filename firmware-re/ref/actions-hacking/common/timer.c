#include "timer.h"
#include "cmu.h"

static uint32_t ticks_per_second(void)
{
#if SOC_FAMILY(SOC_VERSION) == SOC_FAMILY_ATJ225x
    /* HOSC * 9 / 4, TODO need to be proved */
    return 54 * 1000 * 1000;
#elif SOC_FAMILY(SOC_VERSION) == SOC_FAMILY_ATJ227x
    return CMU_get_apb_frequency();
#endif
}

static uint32_t usecs_to_ticks(uint32_t usecs)
{
    return ticks_per_second() / 10000 * usecs / 100;
}

void delay_us(uint32_t usecs)
{
    while (usecs > 65000) {
        delay_us(65000);
        usecs -= 65000;
    }

    REG32(RTC_T0) = 0xffffff;
    REG32(RTC_T0CTL) = BIT(5) | BIT(2);

    uint32_t ticks = usecs_to_ticks(usecs);
    uint32_t wraps = ticks >> 24;
    ticks = 0xffffff - (ticks & 0xffffff);
    while (wraps) {
        uint32_t prev;
        uint32_t now = 0xffffff;
        do {
            prev = now;
            now = REG32(RTC_T0);
        } while (now <= prev);
        wraps--;
    }

    while (REG32(RTC_T0) > ticks)
        ;

    REG32(RTC_T0CTL) = 0;
}
