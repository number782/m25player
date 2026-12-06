#include <stddef.h>
#include <stdint.h>

#include "pmu.h"
#include "cmu.h"
#include "uart.h"
#include "brom.h"
#include "timer.h"

#if SOC_VERSION == 2259
#error "ATJ2259C not supported"
#endif

/* Targeted for X20mini (ATJ2273S+F25Q128JV) */

#include "../common/atj2273regdef.h"

#define SPINOR_PAGE_SIZE (256)
#define SPINOR_NPAGES    (65536) /* W25Q128JV */

union page_buffer {
    uint8_t raw[SPINOR_PAGE_SIZE];
    uint32_t raw32[SPINOR_PAGE_SIZE / sizeof(uint32_t)];
};

static union page_buffer s_pb;

static void spinor_init(void)
{
    REG32(CMU_DEVCLKEN) |= BIT(26); /* GPIO */
    REG32(CMU_DEVCLKEN1) |= BIT(1); /* SPI1 */
    REG32(MFP_CTL1) = (REG32(MFP_CTL1) & 0xffffff0f) | 0x800000a0; /* TODO decode */
    REG32(MFP_CTL0) = REG32(MFP_CTL0) | 0x30000; /* TODO decode */
    REG32(PAD_DRV0) = (REG32(PAD_DRV0) & 0xfff3ffff) | 0x40000; /* TODO decode */
    REG32(SPI1_CLKDIV) = 6; /* AHBCLK/2 / 6 */
    REG32(SPI1_CTL) = BIT(18) /* Enable */
                    | BIT(7) | BIT(6) /* Mode 3 */
                    | BIT(4); /* CS high */

    REG32(SPI1_STAT) = REG32(SPI1_STAT);
}

static int spi_wait4tcom(void)
{
    int timeout = 1000;
    do {
        if (REG32(SPI1_STAT) & BIT(2))
            return 0;
    } while (timeout-- > 0);
    return -1;
}

static void spinor_read_start(uint32_t address)
{
    REG32(SPI1_STAT) |= BIT(5) | BIT(4); /* clear FIFO errors */
    REG32(SPI1_CTL) &= ~BIT(4); /* CS low */
    REG32(SPI1_TXDAT) = 3; /* CMD read */
    spi_wait4tcom();
    REG32(SPI1_TXDAT) = (address >> 16) & 0xff; /* MSB first */
    spi_wait4tcom();
    REG32(SPI1_TXDAT) = (address >> 8) & 0xff;
    spi_wait4tcom();
    REG32(SPI1_TXDAT) = (address >> 0) & 0xff;
    spi_wait4tcom();
}

static void spinor_read_page(union page_buffer* pb)
{
    int i, j, pos = 0;
#if 1
    REG32(SPI1_CTL) = 0x40402c0; /* Endinanness convert, 32-bit data, mode 3, Enable, CS low */
    for (j = 0; j < SPINOR_PAGE_SIZE / 64; j++) {
        /* 64-bytes per iteration */
        REG32(SPI1_STAT) |= BIT(5) | BIT(4); /* clear FIFOs and errors */
        /* Fill tx FIFO with 0s */
        for (i = 0; i < 16; i++)
            REG32(SPI1_TXDAT) = 0;
        for (i = 0; i < 16; i++) {
            while (REG32(SPI1_STAT) & 0x40) /* Rx FIFO empty */
                ;
            pb->raw32[pos++] = REG32(SPI1_RXDAT);
        }
    }
#else
    for (j = 0; j < SPINOR_PAGE_SIZE / 16; j++) {
        /* 16-bytes per iteration */
        REG32(SPI1_STAT) |= BIT(5) | BIT(4); /* clear FIFOs and errors */
        /* Fill tx FIFO with 0s */
        for (i = 0; i < 16; i++)
            REG32(SPI1_TXDAT) = 0;
        for (i = 0; i < 16; i++) {
            while (REG32(SPI1_STAT) & 0x40) /* Rx FIFO empty */
                ;
            pb->raw[pos++] = REG32(SPI1_RXDAT);
        }
    }
#endif
}

static void spinor_read_complete(void)
{
    /* No Endinanness convert, 8-bit data/addr */
    REG32(SPI1_CTL) = BIT(18) /* Enable */
                    | BIT(7) | BIT(6) /* Mode 3 */
                    | BIT(4); /* CS high */
    REG32(SPI1_STAT) |= BIT(5) | BIT(4); /* clear FIFOs and errors */
}

int main(void)
{
    REG32(RTC_WDCTL) = 0;
    PMU_init(&pmu_default_config);
    CMU_init(&cmu_default_config);
    CMU_gate_unneeded();
    UART1_setup(115200);

    UART1_puts("PMU,CMU,UART OK, if you see that\r\n");

    spinor_init();
    spinor_read_start(0xff0000);
    UART1_puts("SPI NOR contents:\r\n");
    for (int i = 0; i < /*SPINOR_NPAGES*/8192/SPINOR_PAGE_SIZE; i++) {
        spinor_read_page(&s_pb);
        for (int j = 0; j < SPINOR_PAGE_SIZE; j++) {
            UART1_put_hex8(s_pb.raw[j]);
        }
        UART1_puts("\r\n");
    }
    spinor_read_complete();

    UART1_puts("Going back to ADFU\r\n");
    /* let's take some time finishing UART transfer */
    delay(20000);

    BROM_enter_ADFU();
    return 0;
}
