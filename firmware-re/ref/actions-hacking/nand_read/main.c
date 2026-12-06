#include <stdint.h>
#include <stddef.h>

#include "uart.h"
#include "pmu.h"
#include "cmu.h"
#include "dram.h"
#include "nand.h"
#include "timer.h"
#include "brom.h"

#if SOC_VERSION == 2259
# error "Not supported yet"
#endif

uint8_t * const IRAM_start  = (uint8_t *)(uintptr_t)0xb4060000;
uint8_t * const IRAM2_start = (uint8_t *)(uintptr_t)0xb4080000;
uint8_t * const DRAM_start  = (uint8_t *)(uintptr_t)0xa0000000;

#define __maybe_unused __attribute__((unused))

static void __maybe_unused
dump_data(const uint8_t *data, uint32_t size, uint32_t split_after)
{
    uint32_t nl_mask = split_after - 1;

    for (uint32_t i = 0; i < size; i++) {
        UART1_put_hex8(data[i]);
        if ((i & nl_mask) == nl_mask) {
            UART1_puts("\r\n");
        }
    }
}

static void __maybe_unused dump_user_data(const uint8_t *udata)
{
    UART1_puts("User data: ");
    dump_data(udata, 8, 8);
}

static void __maybe_unused dump_ecc_errors_count(void)
{
    UART1_puts("ECC fixes: ");
    UART1_put_dec(REG32(NAND_ECCST0));
}

static int __maybe_unused read_id(void)
{
    uint8_t chip_id[8];

    int ret = NAND_chip_read_id(chip_id);
    if (ret != 0) {
        UART1_puts("NAND_chip_read_id failed\r\n");
        return ret;
    }

    UART1_puts("Chip ID: ");
    UART1_put_hex8(chip_id[0]);
    UART1_put_hex8(chip_id[1]);
    UART1_put_hex8(chip_id[2]);
    UART1_put_hex8(chip_id[3]);
    UART1_put_hex8(chip_id[4]);
    if (chip_id[5] || chip_id[6] || chip_id[7])
        UART1_put_hex8(chip_id[5]);
    if (chip_id[6] || chip_id[7])
        UART1_put_hex8(chip_id[6]);
    if (chip_id[7])
        UART1_put_hex8(chip_id[7]);
    UART1_puts("\r\n");
    return ret;
}

static int __maybe_unused read_params_page(void)
{
    for (int i = 0; i < 256; i++)
        IRAM2_start[i] = 0xaa;

    int ret = NAND_chip_read_params_page(IRAM2_start);
    if (ret != 0) {
        UART1_puts("NAND_chip_read_params_page failed\r\n");
        return ret;
    }

    UART1_puts("Chip params page:\r\n");
    dump_data(IRAM2_start, 256, 64);
    return 0;
}

static int __maybe_unused read_status(void)
{
    int ret = NAND_chip_get_status();
    if (ret < 0) {
        UART1_puts("NAND_chip_get_status failed\r\n");
        return ret;
    }

    UART1_puts("Chip status: ");
    UART1_put_hex8(ret & 0xff);
    UART1_puts("\r\n");
    return 0;
}

static int __maybe_unused is_programmed(const uint8_t *data, uint32_t datasz)
{
    uint32_t i = 0;
    do {
        if (data[i] != 0xff)
            return 1;
        i++;
    } while (i < datasz);
    return 0;
}

static void __maybe_unused print_address(uint32_t block, uint32_t page, uint32_t offset)
{
    UART1_put_hex8(block / 256);
    UART1_put_hex8(block % 256);
    UART1_puts(":");
    UART1_put_hex8(page);
    UART1_puts(":");
    UART1_put_dec(offset / 1024);
#if 0
    UART1_puts(" - ");
    UART1_put_dec(REG32(NAND_ECCST0));
    UART1_puts(":");
    UART1_put_hex32(REG32(NAND_UDATAC0));
    UART1_puts(":");
    UART1_put_hex32(REG32(NAND_UDATAC1));
    UART1_puts("\r\n");
#endif
}

static void __maybe_unused check_program_params(nand_write_flags_t flags_to_test)
{
    uint8_t udata[8];
    int ret;
    nand_read_flags_t  read_flags_to_verify = (nand_read_flags_t)flags_to_test;

    UART1_puts("\r\n");
    // clear iram2 regions
    for (int i = 0; i < 1024+128; i++)
        IRAM2_start[i] = 0xaa;

    // reset chip
    NAND_chip_reset();
    // read descrambled data of block 0 page 0 sector 0
    ret = NAND_chip_read_sector(0, 0, 0, IRAM2_start, NAND_RF_LOADER);
    if (ret != 0) {
        UART1_puts("NAND_chip_read_sector failed\r\n");
        return;
    }
    // print them
    dump_data(IRAM2_start, 1024, 64);
    // read user data of previous read operation
    NAND_chip_get_user_data(udata);
    // print them
    dump_user_data(udata);
    // read ECC data of sector 0 in raw mode
    ret = NAND_chip_read_oob(0, 0, IRAM2_start+1024, mt29f64g08c_config.oob_size, false);
    if (ret != 0) {
        UART1_puts("NAND_chip_read_oob failed\r\n");
        return;
    }
    // print them
    dump_data(IRAM2_start+1024, 128, 64);
    UART1_puts("\r\n");
    // reset chip
    NAND_chip_reset();
    // start program block 4 page 0
    ret = NAND_chip_program_page_start(4, 0);
    if (ret != 0) {
        UART1_puts("NAND_chip_program_page_start failed\r\n");
        return;
    }
    // setup user registers to user data
    NAND_chip_set_user_data(udata, 8);
    // write readed data with desired parameters (LOADER params)
    ret = NAND_chip_write_sector(0, IRAM2_start, flags_to_test);
    if (ret != 0) {
        UART1_puts("NAND_chip_write_sector failed\r\n");
        return;
    }

    // clear iram2 regions
    for (int i = 0; i < 1024+128; i++)
        IRAM2_start[i] = 0xaa;

    // read sector 0 from data register back in LOADER mode
    ret = NAND_chip_read_sector(4, 0, 0, IRAM2_start, read_flags_to_verify | NAND_RF_SKIP_READ);
    if (ret == -1) {
        UART1_puts("NAND_chip_read_sector failed\r\n");
        return;
    }
    // verify that ECC is ok
    if (ret == -2) {
        UART1_puts("\r\nECC is not ok\r\n");
    } else {
        UART1_puts("\r\nECC is ok\r\n");
    }
    // print data and user data
    dump_data(IRAM2_start, 1024, 64);
    NAND_chip_get_user_data(udata);
    dump_user_data(udata);
    // read ECC data in raw mode
    ret = NAND_chip_read_oob(0, 0, IRAM2_start+1024, mt29f64g08c_config.oob_size, true);
    if (ret != 0) {
        UART1_puts("NAND_chip_read_oob failed\r\n");
        return;
    }
    // reset chip
    NAND_chip_reset();
    // print them
    dump_data(IRAM2_start+1024, 128, 64);
    UART1_puts("\r\n");
    // visually match the result with expected data

    // it's working - congrats!!!
}

static void __maybe_unused dump_xor_pattern(void)
{
    int ret;

    const uint32_t block = 0;
    for (uint32_t page = 0; page < mt29f64g08c_config.pages_per_block; page++) {
        for (uint32_t offset = 0; offset < mt29f64g08c_config.page_size; offset += mt29f64g08c_config.sector_size) {

            for (int i = 0; i < 1024; i++)
                IRAM2_start[i] = 0x00;

            NAND_chip_reset();

            ret = NAND_chip_program_page_start(block, page);
            if (ret != 0) {
                UART1_puts("NAND_chip_program_page_start failed\r\n");
                return;
            }

            ret = NAND_chip_write_sector(offset, IRAM2_start, NAND_WF_SCRAMBLE);
            if (ret != 0) {
                UART1_puts("NAND_chip_write_sector failed\r\n");
                return;
            }

            ret = NAND_chip_read_sector(block, page, offset, IRAM2_start, NAND_RF_RAW | NAND_RF_SKIP_READ);
            if (ret != 0) {
                UART1_puts("NAND_chip_read_sector failed\r\n");
                return;
            }

            NAND_chip_reset();

            dump_data(IRAM2_start, 1024, 64);
        }
    }
}

int main(void)
{
    int ret = 0;

    PMU_init(&pmu_default_config);
    CMU_init(&cmu_default_config);
    CMU_gate_unneeded();
    UART1_setup(230400);

    UART1_puts("PMU,CMU,UART OK, if you see that\r\n");

    REG8(USB_REG_405) |= 0x80; // Enable IRAM2 for CPU

    ret = NAND_controller_init(&nand_default_config);
    if (ret != 0) {
        UART1_puts("NAND_controller_init failed\r\n");
        goto finish;
    }

    dram_init(180);

#if 0
    ret = read_id();
    if (ret != 0) {
        goto finish;
    }

    ret = NAND_chip_reset();
    if (ret != 0) {
        UART1_puts("NAND_chip_reset failed\r\n");
        goto finish;
    }

    ret = read_params_page();
    if (ret != 0) {
        goto finish;
    }

    ret = read_status();
    if (ret != 0) {
        goto finish;
    }
#endif

    ret = NAND_chip_configure(&mt29f64g08c_config);
    if (ret != 0) {
        UART1_puts("NAND_chip_configure failed\r\n");
        goto finish;
    }

#if 0
    ret = NAND_chip_read_sector(0, 0, 0, IRAM2_start, NAND_RF_LOADER);
    if (ret != 0) {
        UART1_puts("NAND_chip_read_sector failed\r\n");
        goto finish;
    }
    dump_data(IRAM2_start, 1024, 64);
    dump_user_data();

    ret = NAND_chip_read_sector(0, 0, 0, IRAM2_start, NAND_RF_RAW);
    if (ret != 0) {
        UART1_puts("NAND_chip_read_sector failed\r\n");
        goto finish;
    }
    dump_data(IRAM2_start, 1024, 64);

    for (int i = 0; i < mt29f64g08c_config.oob_size; i++)
        IRAM2_start[i] = 0xaa;

    ret = NAND_chip_read_oob(0, 0, IRAM2_start, mt29f64g08c_config.oob_size, false);
    if (ret != 0) {
        UART1_puts("NAND_chip_read_oob failed\r\n");
        goto finish;
    }
    UART1_puts("\r\n");
    dump_data(IRAM2_start, mt29f64g08c_config.oob_size, 64);
    UART1_puts("\r\n");

    ret = NAND_chip_read_sector(0, 0, 0, IRAM2_start, NAND_RF_DESCRAMBLE | NAND_RF_NOECC | NAND_RF_UDAT2);
    dump_user_data();
    ret = NAND_chip_read_sector(0, 0, 0, IRAM2_start, NAND_RF_DESCRAMBLE | NAND_RF_NOECC | NAND_RF_UDAT4);
    dump_user_data();
    ret = NAND_chip_read_sector(0, 0, 0, IRAM2_start, NAND_RF_DESCRAMBLE | NAND_RF_NOECC | NAND_RF_UDAT6);
    dump_user_data();
    ret = NAND_chip_read_sector(0, 0, 0, IRAM2_start, NAND_RF_DESCRAMBLE | NAND_RF_NOECC | NAND_RF_UDAT8);
    dump_user_data();
#endif

#if 0 /* Can dump entire flash */
    int in_data = 0;
    int fault = 0;
    uint8_t udata[8];
    for (uint32_t block = 8; block < mt29f64g08c_config.blocks_count && !fault; block++) {
        for (uint32_t page = 0; page < mt29f64g08c_config.pages_per_block && !fault; page++) {
            for (uint32_t offset = 0; offset < mt29f64g08c_config.page_size; offset += mt29f64g08c_config.sector_size) {
                NAND_chip_read_sector(block, page, offset, DRAM_start+offset, NAND_RF_RAW);
            }
            if (!is_programmed(DRAM_start, mt29f64g08c_config.page_size)) {
                if (in_data) {
                    UART1_puts("Programmed-block-end ");
                    print_address(block, page, 0);
                    UART1_puts("\r\n");
                }
                in_data = 0;
                continue;
            }
            for (uint32_t offset = 0; offset < mt29f64g08c_config.page_size; offset += mt29f64g08c_config.sector_size) {
                if (!in_data) {
                    UART1_puts("Programmed-block-start ");
                    print_address(block, page, offset);
                    UART1_puts("\r\n");
                    in_data = 1;
                }
                ret = NAND_chip_read_sector(block, page, offset, IRAM2_start, NAND_RF_DEFAULT);
                if (ret < 0) {
                    UART1_puts("Read ERROR!!!\r\n");
                    fault = 1;
                    break;
                }
                NAND_chip_get_user_data(udata);
                dump_data(IRAM2_start, mt29f64g08c_config.sector_size, 64);
                dump_ecc_errors_count();
                UART1_putc(' ');
                dump_user_data(udata);
                UART1_puts("\r\n");
            }
            UART1_puts("\r\n");
        }
    }
#endif
    //check_program_params(NAND_WF_SCRAMBLE | NAND_WF_BCH60 | NAND_WF_UDAT8);

finish:
    UART1_puts("Done\r\n");
    delay_us(1000);

    BROM_enter_ADFU();
    return ret;
}
