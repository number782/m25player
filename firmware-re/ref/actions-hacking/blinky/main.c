#include "pmu.h"
#include "cmu.h"
#include "uart.h"
#include "timer.h"
#include "brom.h"

static void charger_enable(void)
{
    REG32(PMU_CHG) |= BIT(31) | 0xda00;
}

static void charger_disable(void)
{
    REG32(PMU_CHG) &= ~BIT(31);

    /* MOS reset logic */
    if (!(REG32(PMU_CHG) & BIT(18)) && (REG32(PMU_REG_24) & BIT(13))) {
        REG32(PMU_CHG) |= BIT(20);
        delay_us(1);
        REG32(PMU_CHG) &= ~BIT(20);
        delay_us(1);
    }
}

static void set_charging_current(int current_idx)
{
    uint32_t reg = REG32(PMU_CHG);
    reg &= ~0x470;
    reg |= current_idx << 4;
    REG32(PMU_CHG) = reg;
}

int main(void)
{
    PMU_init(&pmu_default_config);
    CMU_init(&cmu_default_config);
    CMU_gate_unneeded();
    UART1_setup(115200);

    UART1_puts("PMU,CMU,UART OK, if you see that\r\n");

#if SOC_VERSION == ATJ2273S
/* No pure LED GPIO to control, so UART1 Tx line reused as GPIO,
 * blinks might be observed on USB to TTL converter (GPIOA31 pin 127)*/
# define GPIO_OUTEN GPIO_AOUTEN
# define GPIO_INEN  GPIO_AINEN
# define GPIO_DAT   GPIO_ADAT
# define LED_GPIO_NUM 31
#else
# error "Not implemented"
#endif

    REG32(GPIO_DAT) &= ~BIT(LED_GPIO_NUM);
    REG32(GPIO_INEN) &= ~BIT(LED_GPIO_NUM);
    REG32(GPIO_OUTEN) |= BIT(LED_GPIO_NUM);

    for (int i = 0; i < 10; i++) {
        delay_us(500 * 1000);
        REG32(GPIO_DAT) |= BIT(LED_GPIO_NUM);
        delay_us(500 * 1000);
        REG32(GPIO_DAT) &= ~BIT(LED_GPIO_NUM);
    }

    REG32(GPIO_OUTEN) &= ~BIT(LED_GPIO_NUM);

    UART1_puts("Going back to ADFU\r\n");
    /* let's take some time finishing UART transfer */
    delay(20000);

    BROM_enter_ADFU();
    return 0;
}
