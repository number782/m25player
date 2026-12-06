#include <stdint.h>
#include <stddef.h>

#if SOC_VERSION == 2259
#include "../common/atj2259regdef.h"
#else
#include "../common/atj2273regdef.h"
#endif

static inline void udelay(uint32_t usecs)
{
    uint32_t cycles = usecs;// * 9 / 16;
    for(uint32_t i = 0; i < cycles; i++)
        __asm volatile ("nop");
}

#if SOC_VERSION == 2259
static void target_init(void)
{
    REG32(GPIO_AOUTEN) = 0;
    REG32(GPIO_BOUTEN) = 0;
    REG32(GPIO_AINEN) = 0;
    REG32(GPIO_BINEN) = 0;
    REG32(RTC_WDCTL) = (REG32(RTC_WDCTL) & ~BIT(4)) | BIT(6) | BIT(0); /* disable WDT */

    /* Configure USB interrupt as IP6. IP6 is unmasked in crt0.S */
    REG32(INTC_CFG0) = 0;
    REG32(INTC_CFG1) = 0;
    REG32(INTC_CFG2) = BIT(4);

    /* mask all interrupts to avoid pending irq servicing */
    REG32(INTC_MSK) = 0;

    REG32(CMU_COREPLL) = 0xCA; //pll enable, 24m hosc enable, 60MHz
    udelay(6000);
    REG32(CMU_BUSCLK) = 0x390; // PCLK=PLL/4, CPU=CCLK, SCLK=PLL/2, CCLK=PLL/1.
    udelay(6000);
}
#else
static void target_init(void)
{
    REG32(GPIO_AOUTEN) = 0u;
    REG32(GPIO_BOUTEN) = 0u;
    REG32(GPIO_AINEN) = 0u;
    REG32(GPIO_BINEN) = 0u;
    REG32(RTC_WDCTL) = 1u;   // disable watchdog

    // TODO setup PLL and other clocks
    REG32(PMU_VDD_CTL) = 0x00daaa00;
    udelay(6000);
    REG32(CMU_COREPLL) = 0x2328; // completely opaque initial value is 0x00002308
    udelay(6000);
}
#endif

#if SOC_VERSION == 2259
static void UART1_setup(int baudrate)
{
    REG32(CMU_DEVCLKEN) |= BIT(26) | BIT(22); // GPIO & UARTs

    // make sure UART TX pin is muxed properly
    REG32(GPIO_BOUTEN) &= ~(BIT(15) | BIT(14));
    REG32(GPIO_BINEN) &= ~(BIT(15) | BIT(14));
    REG32(GPIO_MFCTL1) = (REG32(GPIO_MFCTL1) & ~(BIT(7) | BIT(6))) | BIT(31); // U1TR pin function UART1, MFEN

    // enable UART IP and reset it
    REG32(CMU_DEVRST) = ~BIT(22);
    // udelay(1)
    REG32(CMU_DEVRST) = ~0;
    // udelay(1)
    uint32_t cclk = (REG32(CMU_COREPLL) & 0x3f) * 6000000;
    // module clock should be baudrate * 8 for proper work
    uint32_t div = cclk / baudrate / 8;
    if (div > 0)
        div--;
    REG32(CMU_UART1CLK) = BIT(16) + div; // enable clock, set baudrate
    REG32(UART1_CTL) = BIT(15) | 0x3; // (enable & 8-bit data width, no parity, 1 stop bit)
}

#else

static void UART1_setup(int baudrate)
{
    // GPIO enable
    REG32(CMU_DEVCLKEN) |= BIT(26);
    // UART1 enable
    REG32(CMU_DEVCLKEN1) |= BIT(4);

    // reset UART1
    REG32(CMU_DEVRST1) &= ~BIT(4);
    REG32(CMU_DEVRST1) |= BIT(4);

    // I2C pins function set to UART1, MFEN
    REG32(MFP_CTL1) = (REG32(MFP_CTL1) & ~BIT(14)) | BIT(31) | BIT(13);

    // UARTs are driving from ext clock (always?)
    const uint32_t cclk = 24000000;
    // module clock should be baudrate * 8 for proper work
    uint32_t div = cclk / baudrate / 8;
    if (div > 0)
        div--;

    // TODO figure out max divisor (bitmask)
    REG32(CMU_UART1CLK) = div; // set baudrate divider

    REG32(UART1_CTL) = BIT(15) | 0x3; // (enable & 8-bit data width, no parity, 1 stop bit)
}

#endif

static void UART1_putc(char ch)
{
    while (REG32(UART1_STAT) & BIT(6))
        ;
    REG32(UART1_TXDAT) = ch;
}

void UART1_puts(const char* str)
{
    while (*str) {
        UART1_putc(*str);
        str++;
    }
}

void UART1_put_hex32(uint32_t val)
{
    for (int i = 28; i >= 0; i-=4) {
        char c = (val >> i) & 0x0f;
        if (c > 9)
            c += 'a' - 10;
        else
            c += '0';
        UART1_putc(c);
    }
}

void UART1_put_hex8(uint8_t val)
{
    char c = (val >> 4);
    if (c > 9)
        c += 'a' - 10;
    else
        c += '0';
    UART1_putc(c);

    c = val & 0x0f;
    if (c > 9)
        c += 'a' - 10;
    else
        c += '0';
    UART1_putc(c);
}

static void blinky_uart1_tx(void)
{
    UART1_setup(38400);

    while (1) {
        UART1_puts("Hello world!!\r\n");
    }
}

int
__attribute__((noreturn))
main(void)
{
    target_init();
    blinky_uart1_tx();
    while (1);
}
