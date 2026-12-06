#include "uart.h"
#include "cmu.h"
#include "timer.h"

#if SOC_FAMILY(SOC_VERSION) == SOC_FAMILY_ATJ225x

void UART1_setup(int baudrate)
{
     /* GPIO & UARTs */
    REG32(CMU_DEVCLKEN) |= BIT(26) | BIT(22);

    /* make sure UART TX pin is muxed properly */
    REG32(GPIO_BOUTEN) &= ~(BIT(15) | BIT(14));
    REG32(GPIO_BINEN) &= ~(BIT(15) | BIT(14));
    /* U1TR pin function UART1, MFEN */
    REG32(GPIO_MFCTL1) = (REG32(GPIO_MFCTL1) & 0xffffff3f) | BIT(31);

    /* reset UART IP */
    REG32(CMU_DEVRST) &= ~BIT(22);
    delay(10);
    REG32(CMU_DEVRST) |= BIT(22);
    delay(10);
    uint32_t cclk = CMU_get_core_pll_frequency();

    /* module clock should be baudrate*8 */
    uint32_t div = cclk / baudrate / 8;
    if (div > 0)
        div--;

    /* FIXME Incorrect baudrate produced but what we can do? */
    if (div > 0xffff)
        div = 0xffff;

    REG32(CMU_UART1CLK) = BIT(16) | div;

    /* enable, 8-bit data width, no parity, 1 stop bit */
    REG32(UART1_CTL) = BIT(15) | 0x3;
}

#elif SOC_FAMILY(SOC_VERSION) == SOC_FAMILY_ATJ227x

void UART1_setup(int baudrate)
{
    REG32(CMU_DEVCLKEN) |= BIT(26);
    REG32(CMU_DEVCLKEN1) |= BIT(4);

    REG32(CMU_DEVRST1) &= ~BIT(4);
    REG32(CMU_DEVRST1) |= BIT(4);

    /* I2C pins function set to UART1, MFEN */
    REG32(GPIO_AOUTEN) &= ~(BIT(31) | BIT(30));
    REG32(GPIO_AINEN) &= ~(BIT(31) | BIT(30));
    REG32(MFP_CTL1) = (REG32(MFP_CTL1) & ~(0b11 << 13)) | BIT(31) | (0b01 << 13);

    /* UARTs will be driven from HOSC clock here */
    const uint32_t cclk = 24000000;
    /* module clock should be baudrate*8 */
    uint32_t div = cclk / baudrate / 8;
    if (div > 0)
        div--;

    /* FIXME Incorrect baudrate produced but what we can do? */
    if (div > 0x1ff)
        div = 0x1ff;

    REG32(CMU_UART1CLK) = div;

    /* enable, 8-bit data width, no parity, 1 stop bit */
    REG32(UART1_CTL) = BIT(15) | 0x3;
}

#endif

void UART1_putc(char ch)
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

void UART1_put_dec(uint32_t i)
{
    char buf[15];
    buf[14] = 0;
    int pos = 14;
    do {
        pos--;
        buf[pos] = (i % 10) + '0';
        i /= 10;
    } while (i > 0);
    UART1_puts(buf+pos);
}
