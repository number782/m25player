#include <stdint.h>
#include <stddef.h>

#include "timer.h"
#include "pmu.h"
#include "cmu.h"
#include "uart.h"
#include "brom.h"

#define AWAITING_EJTAG 1

// ATJ2259C: Has RTC and 2 timers, MIPS24k has also 2 timers

// ATJ2273C: No RTC, has 2 timers, MIPS24k has also 2 timers

// ATJ2273S: Seems like it has RTC but X20 has no 32.768k oscillator. Has 2 timers, MIPS24k has also 2 timers.

// For linux it's important to find a way to run timer from non-updatable source clock
// but it seems like RTC timers work on APB clock which updated with core PLL.

int main(void)
{
    PMU_init(&pmu_default_config);
    CMU_init(&cmu_default_config);
    CMU_gate_unneeded();
    UART1_setup(115200);

    UART1_puts("PMU,CMU,UART OK, if you see that\r\n");

#if AWAITING_EJTAG
    /* enable EJTAG pins on keys */
    REG32(MFP_CTL1) = (REG32(MFP_CTL1) & 0xe0ffffff) | 0x0b000000;
    REG32(GPIO_BINEN) &= ~(BIT(26) | BIT(27) | BIT(28) | BIT(29) | BIT(30) | BIT(31));
    REG32(GPIO_BOUTEN) &= ~(BIT(26) | BIT(27) | BIT(28) | BIT(29) | BIT(30) | BIT(31));

#endif

    UART1_puts("Prepare your stopwatch for measuring ticks for 100 seconds. Delay before start - 10 seconds.\r\n");
    delay_us(10 * 1000*1000);
    for (int i = 0; i < 10; i++) {
        UART1_putc('0' + i % 10);
        delay_us(1000*1000);
    }
    UART1_puts("\r\n");

#if AWAITING_EJTAG
    UART1_puts("Awaiting connection on JTAG\r\n");
    while (1)
        ;
#endif

    UART1_puts("Going back to ADFU\r\n");
    /* let's take some time finishing UART transfer */
    delay(20000);

    BROM_enter_ADFU();
    return 0;
}
