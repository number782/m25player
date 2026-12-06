#include <stdbool.h>

#include "pmu.h"
#include "cmu.h"
#include "uart.h"
#include "timer.h"
#include "brom.h"
#include "mmc.h"


static void dump_data(const uint8_t *data, uint32_t size, uint32_t split_after)
{
    uint32_t nl_mask = split_after - 1;

    for (uint32_t i = 0; i < size; i++) {
        UART1_put_hex8(data[i]);
        if ((i & nl_mask) == nl_mask) {
            UART1_puts("\r\n");
        }
    }
}

static uint32_t card_get_capacity_mb(sdmmc_card_t *card)
{
    const cid_csd_reg_t *card_csd = &card->csd;
    if (card_csd->csd_v1.csd_structure == 0) {
        return (card_csd->csd_v1.c_size + 1)
             * (2 << (card_csd->csd_v1.c_size_mult + 2))
             * (2 << card_csd->csd_v1.read_bl_len)
             / (1024 * 1024);
    } else if (card_csd->csd_v2.csd_structure == 1) {
        return (card_csd->csd_v2.c_size + 1) / 2;
    }
    return 0;
}

static int card_read(sdmmc_card_t *card, uint32_t start_sector, uint32_t num_sectors, uint8_t* dst)
{
    int ret;
    if (num_sectors == 1)
        ret = sdmmc_card_read_single_page(card, start_sector, dst);
    else
        ret = sdmmc_card_read_multiple_pages(card, start_sector, num_sectors, dst);

    return ret;
}

static int card_write(sdmmc_card_t *card, uint32_t start_sector, uint32_t num_sectors, const uint8_t* src)
{
    int ret;
    if (num_sectors == 1)
        ret = sdmmc_card_write_single_page(card, start_sector, src);
    else
        ret = sdmmc_card_write_multiple_pages(card, start_sector, num_sectors, src);

    return ret;
}

#if SOC_VERSION == ATJ2273C
uint8_t * const IRAM2_start = (uint8_t *)(uintptr_t)0xb4080000;
#define IO_BUFFER IRAM2_start
#endif

#if SOC_VERSION == ATJ2259C || SOC_VERSION == ATJ2273S
static uint32_t buffer[4096/4];
#define IO_BUFFER ((uint8_t *)buffer)
#endif

#if SOC_VERSION == ATJ2259C
#define HOST_INSTANCE 0 /* SD0 with CLKA */
#define BUS_WIDTH 4
#endif

#if SOC_VERSION == ATJ2273S || SOC_VERSION == ATJ2273C
#define HOST_INSTANCE 1 /* SD1 with CLKA */
#define BUS_WIDTH 1 /* FIXME 4-bit bus width not works on 2273 */
#endif

int main(void)
{
    PMU_init(&pmu_default_config);
    CMU_init(&cmu_default_config);
    CMU_gate_unneeded();
    UART1_setup(115200);

    UART1_puts("PMU,CMU,UART OK, if you see that\r\n");

#if SOC_VERSION == ATJ2273C
    REG8(USB_REG_405) |= 0x80; /* Enable IRAM2 for CPU */
#endif

    bool ok; int ret;

    sdmmc_host_t host = sdmmc_get_host_instance(HOST_INSTANCE);
    sdmmc_card_t *card = sdmmc_get_card_for_host(host);

    ret = sdmmc_host_init(host, 0, BUS_WIDTH);
    ok = ret == 0;
    if (ok) {
        UART1_puts("Host init ok!\r\n");
    } else {
        UART1_puts("Host init failure!\r\n");
    }

    if (ok) {
        ret = sdmmc_card_reset(card);
        ok = ret == 0;
        if (ok) {
            UART1_puts("Card detect ok!\r\n");
        } else {
            UART1_puts("No card found!\r\n");
        }
    }

    if (ok) {
        ret = sdmmc_card_identify(card);
        ok = ret == 0;
        if (ok) {
            UART1_puts("Card capacity: ");
            UART1_put_dec(card_get_capacity_mb(card));
            UART1_puts("MB\r\n");
        } else {
            UART1_puts("Card identify failed!\r\n");
        }
    }

    if (ok) {
        ret = sdmmc_card_select(card);
        ok = ret == 0;
        if (ok) {
            UART1_puts("Card selected!\r\n");
        } else {
            UART1_puts("Card select failed!\r\n");
        }
    }

    if (ok) {
        for (int i = 0; i < 3 && ok; i++) {

            for (int i = 0; i < 1024; i++)
                IO_BUFFER[i] = 0xaa;

            ret = card_read(card, i * 2, 2, IO_BUFFER);
            ok = ret == 0;
            if (ok) {
                UART1_put_hex32(i);
                UART1_puts("\r\n");
                dump_data(IO_BUFFER, 1024, 64);
            } else {
                UART1_puts("Read failed!\r\n");
            }
        }
#if 1
        for (int i = 0; i < 1024; i++)
            IO_BUFFER[i] = 0xaa;
        ret = card_read(card, 0 * 8, 1, IO_BUFFER);
        if (ret == 0) {
            UART1_puts("Write!\r\n");
            ret = card_write(card, 512, 1, IO_BUFFER);
        }
        ok = ret == 0;
        if (ok)
            UART1_puts("Post write!\r\n");

        ret = card_read(card, 512, 2, IO_BUFFER+1024);
        ok = ret == 0;
        if (ok) {
            dump_data(IO_BUFFER, 2048, 64);
        } else {
            UART1_puts("Read failed!\r\n");
        }
#endif
    }
    if (ret) {
        UART1_puts("Error code: -");
        UART1_put_dec(-ret);
        UART1_puts("\r\n");
    }
    UART1_puts("Going back to ADFU\r\n");
    /* let's take some time finishing UART transfer */
    delay(20000);

    BROM_enter_ADFU();
    return 0;
}
