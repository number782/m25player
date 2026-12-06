#include <stddef.h>
#include <errno.h>

#include "mmc.h"
#include "timer.h"
#include "cmu.h"

#define CMD0   (0)  /* bc   R1  GO_IDLE_STATE (Resets all cards to idle state) */
#define CMD2   (2)  /* bcr  R2  ALL_SEND_CID  (Asks any card to send CID) */
#define CMD3   (3)  /* bcr  R6  SEND_RELATIVE_ADDR (Asks the card to publish a new RCA) */
/* CMD6 may have a bug with CRC7, increasing clk to 2M workarounds it */
#define CMD7   (7)  /* ac   R1b SELECT/DESELECT_CARD */
#define CMD8   (8)  /* bcr  R7  SEND_IF_COND (Sends interface condition & asks for supported voltage by card) */
#define CMD9   (9)  /* ac   R2  SEND_CSD (Addressed card send its CSD) */
#define CMD12  (12) /* ac   R1b STOP_TRANSMISSION (Forces the card to stop transmission) */
#define CMD17  (17) /* adtc R1  READ_SINGLE_BLOCK (BLock size of SDSC variable, SDHC - 512 bytes) */
#define CMD18  (18) /* adtc R1  READ_MULTIPLE_BLOCK (Sends data until STOP_TRANSMISSION) */
#define CMD24  (24) /* adtc R1  WRITE_BLOCK (BLock size of SDSC variable, SDHC - 512 bytes) */
#define CMD25  (25) /* adtc R1  WRITE_MULTIPLE_BLOCK (Awaits data until STOP_TRANSMISSION) */
#define CMD55  (55) /* ac   R1  APP_CMD (Indicated to the card that the next CMD is ACMD) */

#define ACMD6  (6)  /* ac   R1  SET_BUS_WIDTH (Defines data bus width) */
#define ACMD41 (41) /* bcr  R3  SD_SEND_OP_COND (tldr) */
#define ACMD51 (51) /* adtc R1  SEND_SCR (Reads the SD Configuration Register) */

typedef struct {
    uint32_t reserved_bits;
    uint8_t echoback;
    uint8_t voltage_accepted;
} sd_r7_rsp_t;

#define SD_DMA_CHAN 0

typedef struct sdmmc_host {
    uint8_t instance;
    uint8_t hw_instance;
    uint8_t max_bus_width;
    uint8_t current_bus_width;
    bool    alt_clk_pin;
    uint32_t max_freq;
    uint32_t current_freq;
    uint32_t rw_delay;
} sdmmc_host;

static void sdmmc_wait4complete(sdmmc_host *host);

#define MAX_BLK_NUM 255

#if SOC_FAMILY(SOC_VERSION) == SOC_FAMILY_ATJ225x

static const sdmmc_host def_sds[2] = {
    {
        .instance = 0,
        .hw_instance = 0,
        .max_bus_width = 8,
        .max_freq = 52000000,
        .alt_clk_pin = false,
    },
    {
        .instance = 1,
        .hw_instance = 0,
        .max_bus_width = 8,
        .max_freq = 52000000,
        .alt_clk_pin = true,
    },
};

static uint32_t get_bit_clock_source_freq(void)
{
    return CMU_get_ahb_frequency();
}

static void sdmmc_host_reset(int hwindex)
{
    (void) hwindex; /* both use same hardware, except IO pins */

    REG32(DMACH_CMD(SD_DMA_CHAN))  = 0;
    REG32(DMA_CTL) |= 0x10000 << SD_DMA_CHAN;

    REG32(CMU_DEVRST) &= ~BIT(6);
    delay(10);
    REG32(CMU_DEVRST) |= BIT(6);
    delay(10);
}

static void sdmmc_host_hwinit(int hwindex)
{

    REG32(PMU_CTL) |= BIT(14); /* VCCOUT Enable */
    delay(3000);
    REG32(CMU_DEVCLKEN) |= BIT(26) | BIT(11) | BIT(8); /* GPIO/MFP & SDMMC & DMA */
    REG32(GPIO_MFCTL1) |= BIT(31);
    if (SD_DMA_CHAN >= 4) {
        REG32(CMU_DMACLK) |= (1 << SD_DMA_CHAN) >> 4;
    }

    sdmmc_host_reset(hwindex);
}

static void sdmmc_switch_mf_pins(sdmmc_host *host)
{
    REG32(GPIO_MFCTL0) = (REG32(GPIO_MFCTL0) & ~(0x07 <<  0)) | (0x04 <<  0); // NAND_D15_8 -> SD_D7_0
    REG32(GPIO_MFCTL0) = (REG32(GPIO_MFCTL0) & ~(0x07 << 22)) | (0x04 << 22); // NF_CLE -> SD_CMD?
    if (host->alt_clk_pin) {
        //REG32(GPIO_MFCTL0) = ?;
    } else {
        REG32(GPIO_MFCTL0) = (REG32(GPIO_MFCTL0) & ~(0x03 << 20)) | (0x03 << 20); // CEB6(CE6) -> SD_CLK0
    }

    uint32_t sd_en = 0x480; /* RESE=1, EN=1 */
    switch (host->current_bus_width) {
        case 8:
            sd_en |= 2;
            break;
        case 4:
            sd_en |= 1;
            break;
        case 1:
        default:
            sd_en |= 0;
            break;
    }
    if (host->alt_clk_pin)
        sd_en |= BIT(8);
    if (SD_DMA_CHAN > 3)
        sd_en |= BIT(6);

    REG32(SD_EN) = sd_en;
}

static void sdmmc_host_switch_freq(sdmmc_host *host, uint32_t freq)
{
    uint32_t div, real_div, real_freq, src_freq;

    src_freq = get_bit_clock_source_freq();
    div = (src_freq + freq - 1) / freq;
    real_div = div ? div : 1;

    if (div > 16) {
        div = (div + 128 - 1) / 128;
        if (div > 16)
            div = 16;
        if (div > 0)
            div--;
        real_div = (div + 1) * 128;
        div |= 0x10;
    } else if (div > 0)
        div--;

    REG32(CMU_SDCLK) = div | BIT(5);

    real_freq = src_freq / real_div;

    host->rw_delay = 0x00; /* not supported */

    host->current_freq = real_freq;
}

static void sdmmc_send_clock_cyles(sdmmc_host *host, uint32_t cycles)
{
    (void) cycles;
    REG32(SD_CTL) = 0x00b8; /* how many cycles is it? */
    sdmmc_wait4complete(host);
}

static void dma_configure_sd2mem(sdmmc_host *host, uint32_t num_bytes, uint8_t* dst)
{
    (void)host;

    REG32(DMACH_CMD(SD_DMA_CHAN))  = 0;
    REG32(DMA_CTL) |= 0x10000 << SD_DMA_CHAN;
    REG32(DMACH_MODE(SD_DMA_CHAN)) = (uintptr_t)dst & BIT(28) ? 0x8c01b4 : 0x8401b4; /* IRAM vs DRAM */
    REG32(DMACH_SRC(SD_DMA_CHAN))  = (SD_DAT) & 0x1fffffff;
    REG32(DMACH_DST(SD_DMA_CHAN))  = (uintptr_t)dst & 0x1fffffff;
    REG32(DMACH_CNT(SD_DMA_CHAN))  = num_bytes;
    REG32(SD_FIFOCTL) = 0x050;
}

static void dma_configure_mem2sd(sdmmc_host *host, uint32_t num_bytes, const uint8_t* src)
{
    (void)host;

    REG32(DMA_CTL) |= 0x10001 << SD_DMA_CHAN;
    REG32(DMACH_CMD(SD_DMA_CHAN))  = 0;
    REG32(DMACH_MODE(SD_DMA_CHAN)) = (uintptr_t)src & BIT(28) ? 0x01b4008c : 0x01b40084; /* IRAM vs DRAM */
    REG32(DMACH_SRC(SD_DMA_CHAN))  = (uintptr_t)src & 0x1fffffff;
    REG32(DMACH_DST(SD_DMA_CHAN))  = (SD_DAT) & 0x1fffffff;
    REG32(DMACH_CNT(SD_DMA_CHAN))  = num_bytes;
    REG32(SD_FIFOCTL) = 0x50; // ?
}

#elif SOC_FAMILY(SOC_VERSION) == SOC_FAMILY_ATJ227x

static const sdmmc_host def_sds[3] = {
#if 0 /* no SD0_CLKA pin present on ATJ2273x. ATJ2275 and ATJ2279 have this one */
    {
        .instance = 0,
        .hw_instance = 0,
        .max_bus_width = 8,
        .alt_clk_pin = false,
    },
#endif
    {
        .instance = 0,
        .hw_instance = 0,
        .max_bus_width = 8,
        .max_freq = 52000000,
        .alt_clk_pin = true,
    },
    {
        .instance = 1,
        .hw_instance = 1,
        .max_bus_width = 4,
        .max_freq = 52000000, /* 75MHz definitely works on ATJ2273C but not ATJ2273S */
        .alt_clk_pin = false,
    },
    {
        .instance = 2,
        .hw_instance = 1,
        .max_bus_width = 4,
        .max_freq = 52000000,
        .alt_clk_pin = true,
    },
};

static uint32_t get_bit_clock_source_freq(void)
{
    return CMU_get_ahb_frequency();
}

static void sdmmc_host_reset(int hwindex)
{
    (void) hwindex; /* both use same hardware, except IO pins */

    REG32(DMACH_CMD(SD_DMA_CHAN))  = 0;
    REG32(DMA_CTL) |= 0x10000 << SD_DMA_CHAN;

    REG32(CMU_DEVRST) &= ~BIT(7);
    delay(10);
    REG32(CMU_DEVRST) |= BIT(7);
    delay(10);
}

static void sdmmc_host_hwinit(int hwindex)
{
#if 0 /* 2273 don't have VCCOUT */
    REG32(PMU_CTL2) &= ~0x0f;
    REG32(PMU_CTL1) |= BIT(30);
    delay(300000);
    REG32(PMU_CTL1) &= ~BIT(30);
    REG32(PMU_CTL2) |= 0x0d; /* 3.1V? */
    delay(30000);
#endif
    REG32(CMU_DEVCLKEN) |= BIT(26) | BIT(15) | BIT(8); /* GPIO/MFP & SDMMC & DMA */
    REG32(DMA_CTL) |= BIT(SD_DMA_CHAN);
    REG32(MFP_CTL1) |= BIT(31);

    sdmmc_host_reset(hwindex);
}

static void sdmmc_switch_mf_pins(sdmmc_host *host)
{
    static uint8_t prev_active_instance = 0xff;

    if (prev_active_instance == host->instance)
        return; /* already, nothing to do */

    switch (prev_active_instance) {
        case 0: /* disable SD0_CLKB  (GPIOA2) */
            REG32(GPIO_ADAT) |= BIT(2);
            REG32(GPIO_AOUTEN) |= BIT(2);
            break;
        case 1: /* disable SD1_CLKA (GPIOB0) */
            REG32(GPIO_BDAT) |= BIT(0);
            REG32(GPIO_BOUTEN) |= BIT(0);
            break;
        case 2: /* disable SD1_CLKB (GPIOA3) */
            REG32(GPIO_ADAT) |= BIT(3);
            REG32(GPIO_AOUTEN) |= BIT(3);
            break;
    }

    switch (host->instance) {
        case 0: /* enable back SD0_CLKB  (GPIOA2) */
            REG32(GPIO_AOUTEN) &= ~BIT(2);
            if (host->max_bus_width == 8) {
                REG32(MFP_CTL0) &= ~(0x07000000); /* SD0DH */
            }
            REG32(MFP_CTL0) &= ~(0x00f00003); /* SD0DL | SD0_CMD | NFCEB0 */
            REG32(MFP_CTL0) |= 0x00000002; /* NFCEB0 */
            break;
        case 1: /* enable back SD1_CLKA (GPIOB0) */
            REG32(GPIO_BOUTEN) &= ~BIT(0);
            REG32(MFP_CTL0) &= ~(0x1f000000); /* SD1_CMD | SD1_CLKA | SD0DH */
            REG32(MFP_CTL0) |= 0x01000000; /* SD0DH */
            break;
        case 2: /* disable SD1_CLKB (GPIOA3) */
            REG32(GPIO_AOUTEN) &= ~BIT(3);
            REG32(MFP_CTL0) &= ~(0x1700000c); /* SD1_CMD | SD0DH | NFCEB1 */
            REG32(MFP_CTL0) |= 0x01000008; /* SD0DH | NFCEB1 */
            break;
    }

    uint32_t sd_en = 0x480; /* RESE=1, EN=1 */
    switch (host->current_bus_width) {
        case 8:
            sd_en |= 2;
            break;
        case 4:
            sd_en |= 1;
            break;
        case 1:
        default:
            sd_en |= 0;
            break;
    }
    if (host->alt_clk_pin)
        sd_en |= BIT(8);
    if (SD_DMA_CHAN > 3)
        sd_en |= BIT(6);
    REG32(SD_EN) = sd_en;

    prev_active_instance = host->instance;
}

static void sdmmc_host_switch_freq(sdmmc_host *host, uint32_t freq)
{
    uint32_t div, real_div, real_freq, src_freq;

    src_freq = get_bit_clock_source_freq();
    div = (src_freq + freq - 1) / freq;
    real_div = div ? div : 1;

    if (div > 16) {
        div = (div + 128 - 1) / 128;
        if (div > 16)
            div = 16;
        if (div > 0)
            div--;
        real_div = (div + 1) * 128;
        div |= 0x10;
    } else if (div > 0)
        div--;

    REG32(CMU_SDCLK) = div;

    real_freq = src_freq / real_div;

    host->current_freq = real_freq;

    uint32_t pad_drv0_clear = 0;
    switch (host->instance) {
        case 0:
            if (host->max_bus_width == 8)
                pad_drv0_clear = 0x0ff00003;
            else
                pad_drv0_clear = 0x03f00003;
            break;
        case 1:
            pad_drv0_clear = 0xfc000000;
            break;
        case 2:
            pad_drv0_clear = 0xcc00000c;
            break;
    }

    uint32_t pad_drv0_set = 0;

    if (real_freq < 1000000 /* arbitrary threshold */) {
        /* low drive strength */
        pad_drv0_set = 0;
        /* highest delays for clocks <1MHz */
        host->rw_delay = 0xff;
    } else if (real_freq < 26000000 /* arbitrary threshold */) {
        /* mid drive strength */
        pad_drv0_set = 0x55500005;
        /* mid delays 1M .. 26M */
        host->rw_delay = 0xaa;
    } else {
        /* high drive strength */
        pad_drv0_set = 0xaaa0000a;
        /* low delays >26M */
        host->rw_delay = 0x88;
    }

    pad_drv0_set &= pad_drv0_clear;
    REG32(PAD_DRV0) = (REG32(PAD_DRV0) & ~pad_drv0_clear) | pad_drv0_set;
}

static void sdmmc_send_clock_cyles(sdmmc_host *host, uint32_t cycles)
{
    cycles = (cycles + 16 - 1) / 16;
    if (cycles > 16)
        cycles = 16; /* 256, maximum */
    cycles &= 0xf;
    REG32(SD_CTL) = 0x0088 | (cycles << 8) | (host->rw_delay << 16);
    sdmmc_wait4complete(host);
}

static void dma_configure_sd2mem(sdmmc_host *host, uint32_t num_bytes, uint8_t* dst)
{
    (void)host;

    REG32(DMA_CTL) |= 0x10000 << SD_DMA_CHAN;
    REG32(DMACH_CMD(SD_DMA_CHAN))  = 0;
    REG32(DMACH_MODE(SD_DMA_CHAN)) = (uintptr_t)dst & BIT(28) ? 0x40056 : 0x120056; /* IRAM vs DRAM */
    REG32(DMACH_SRC(SD_DMA_CHAN))  = (SD_DAT) & 0x1fffffff;
    REG32(DMACH_DST(SD_DMA_CHAN))  = (uintptr_t)dst & 0x1fffffff;
    REG32(DMACH_CNT(SD_DMA_CHAN))  = num_bytes;
}

static void dma_configure_mem2sd(sdmmc_host *host, uint32_t num_bytes, const uint8_t* src)
{
    (void)host;

    REG32(DMA_CTL) |= 0x10000 << SD_DMA_CHAN;
    REG32(DMACH_CMD(SD_DMA_CHAN))  = 0;
    REG32(DMACH_MODE(SD_DMA_CHAN)) = (uintptr_t)src & BIT(28) ? 0x560004 : 0x560012; /* IRAM vs DRAM */
    REG32(DMACH_SRC(SD_DMA_CHAN))  = (uintptr_t)src & 0x1fffffff;
    REG32(DMACH_DST(SD_DMA_CHAN))  = (SD_DAT) & 0x1fffffff;
    REG32(DMACH_CNT(SD_DMA_CHAN))  = num_bytes;
}

#endif

#define NUM_INSTANCES(x) (sizeof(x) / sizeof(x[0]))

static sdmmc_host sds[NUM_INSTANCES(def_sds)];
static sdmmc_card_t cards[NUM_INSTANCES(def_sds)];


static void sdmmc_wait4complete(sdmmc_host *host)
{
    (void)host;

    while (REG32(SD_CTL) & 0x80)
        ;
}

static uint32_t sdmmc_wait4complete_with_timeout(sdmmc_host *host, uint32_t timeout)
{
    (void)host;

    while ((REG32(SD_CTL) & 0x80) != 0 && timeout)
        timeout--;
    return timeout;
}

static uint32_t sdmmc_wait4dma_done_with_timeout(sdmmc_host *host, uint32_t timeout)
{
    (void)host;

    while (REG32(DMACH_CMD(SD_DMA_CHAN)) != 0 && timeout)
        timeout--;
    while ((REG32(SD_CTL) & 0x80) != 0 && timeout)
        timeout--;
    return timeout;
}

#define CLNR   (BIT(4))
#define WC16ER (BIT(2)) /* CRC16 error detected on write */
#define RC16ER (BIT(1)) /* CRC16 error detected on read */
#define CRC7ER (BIT(0)) /* CRC7 error detected */

static int sdmmc_send_cmd_r1(sdmmc_host *host, uint8_t cmd, uint32_t arg, uint32_t *out_r1)
{
    REG32(SD_ARG) = arg;
    REG32(SD_CMD) = cmd;
    REG32(SD_CTL) = 0x0081 | (host->rw_delay << 16);
    sdmmc_wait4complete(host);

    if ((REG32(SD_STATE) & CLNR))
        return -ENODEV;

    if (out_r1) {
        uint32_t rspbuf0 = REG32(SD_RSPBUF0);
        uint32_t rspbuf1 = REG32(SD_RSPBUF1);
        *out_r1 = (rspbuf0 >> 8) | (rspbuf1 << 24);
    }

    return REG32(SD_STATE) & CRC7ER ? -EIO : 0;
}

static int sdmmc_send_cmd_r1b(sdmmc_host *host, uint8_t cmd, uint32_t arg, uint32_t *out_r1)
{
    REG32(SD_ARG) = arg;
    REG32(SD_CMD) = cmd;
    REG32(SD_CTL) = 0x0083 | (host->rw_delay << 16);
    if (sdmmc_wait4complete_with_timeout(host, 100000) == 0) {
        sdmmc_host_reset(host->hw_instance);
        sdmmc_switch_mf_pins(host);
        return -ETIMEDOUT;
    }

    if ((REG32(SD_STATE) & CLNR))
        return -ENODEV;

    if (out_r1) {
        uint32_t rspbuf0 = REG32(SD_RSPBUF0);
        uint32_t rspbuf1 = REG32(SD_RSPBUF1);
        *out_r1 = (rspbuf0 >> 8) | (rspbuf1 << 24);
    }

    return REG32(SD_STATE) & CRC7ER ? -EIO : 0;
}

static int sdmmc_send_cmd_r1_with_data_read(sdmmc_host *host, uint8_t cmd, uint32_t arg, uint32_t *out_r1, uint32_t sz, uint8_t *out_data)
{
    const uint32_t block_size = 512;
    uint32_t buf_size = sz > block_size ? block_size : sz;
    uint32_t num_blocks = (sz + block_size - 1) / block_size;
    int ret = 0;

    if (sz > block_size && (sz & (block_size - 1)) != 0)
        return -EINVAL; /* No workaround, as there's no SD_BUF_SIZE like S500 has. */
    if (num_blocks > MAX_BLK_NUM)
        return -E2BIG; /* TODO split it out */

    REG32(SD_BLK_SIZE) = buf_size;
    REG32(SD_BLK_NUM) = num_blocks;
    REG32(SD_ARG) = arg;
    REG32(SD_CMD) = cmd;

    dma_configure_sd2mem(host, sz, out_data);

    REG32(DMACH_CMD(SD_DMA_CHAN)) = 1;
    REG32(SD_CTL) = 0x0084 | (host->rw_delay << 16);

    if (sdmmc_wait4dma_done_with_timeout(host, 5000 * num_blocks) == 0) {
        REG32(DMACH_CMD(SD_DMA_CHAN))  = 0;
        sdmmc_host_reset(host->hw_instance);
        sdmmc_switch_mf_pins(host);
        return -ETIMEDOUT;
    } else if ((REG32(SD_STATE) & CLNR) != 0) {
        return -ENODEV;
    } else if ((REG32(SD_STATE) & (CRC7ER | RC16ER)) != 0) {
        ret = -EIO;
    }

    if (out_r1) {
        uint32_t rspbuf0 = REG32(SD_RSPBUF0);
        uint32_t rspbuf1 = REG32(SD_RSPBUF1);
        *out_r1 = (rspbuf0 >> 8) | (rspbuf1 << 24);
    }

    return ret;
}

static int sdmmc_send_cmd_r1_with_data_write(sdmmc_host *host, uint8_t cmd, uint32_t arg, uint32_t *out_r1, uint32_t sz, const uint8_t *data)
{
    const uint32_t block_size = 512;
    uint32_t buf_size = sz > block_size ? block_size : sz;
    uint32_t num_blocks = (sz + block_size - 1) / block_size;
    int ret = 0;

    if (sz > block_size && sz & (block_size - 1))
        return -EINVAL; /* No workaround. */
    if (num_blocks > MAX_BLK_NUM)
        return -E2BIG; /* TODO split it out */

    REG32(SD_BLK_SIZE) = buf_size;
    REG32(SD_BLK_NUM) = num_blocks;
    REG32(SD_ARG) = arg;
    REG32(SD_CMD) = cmd;

    dma_configure_mem2sd(host, sz, data);

    REG32(DMACH_CMD(SD_DMA_CHAN)) = 1;
    REG32(SD_CTL) = 0x0085 | (host->rw_delay << 16);

    if (sdmmc_wait4dma_done_with_timeout(host, 10000 * num_blocks) == 0) {
        REG32(DMACH_CMD(SD_DMA_CHAN))  = 0;
        sdmmc_host_reset(host->hw_instance);
        sdmmc_switch_mf_pins(host);
        return -ETIMEDOUT;
    } else if ((REG32(SD_STATE) & CLNR) != 0) {
        return -ENODEV;
    } else if ((REG32(SD_STATE) & (CRC7ER | WC16ER)) != 0) {
        ret = -EIO;
    }

    if (out_r1) {
        uint32_t rspbuf0 = REG32(SD_RSPBUF0);
        uint32_t rspbuf1 = REG32(SD_RSPBUF1);
        *out_r1 = (rspbuf0 >> 8) | (rspbuf1 << 24);
    }

    return ret;
}

static int sdmmc_send_cmd_r2(sdmmc_host *host, uint8_t cmd, uint32_t arg, cid_csd_reg_t *out_r2)
{
    REG32(SD_ARG) = arg;
    REG32(SD_CMD) = cmd;
    REG32(SD_CTL) = 0x0082 | (host->rw_delay << 16);
    sdmmc_wait4complete(host);

    if ((REG32(SD_STATE) & CLNR))
        return -ENODEV;

    if (out_r2) {
        uint32_t rspbuf0 = REG32(SD_RSPBUF0);
        uint32_t rspbuf1 = REG32(SD_RSPBUF1);
        uint32_t rspbuf2 = REG32(SD_RSPBUF2);
        uint32_t rspbuf3 = REG32(SD_RSPBUF3);
        out_r2->raw[0] = rspbuf0;
        out_r2->raw[1] = rspbuf1;
        out_r2->raw[2] = rspbuf2;
        out_r2->raw[3] = rspbuf3;
    }

    return REG32(SD_STATE) & CRC7ER ? -EIO : 0;
}

static int sdmmc_send_cmd_r3(sdmmc_host *host, uint8_t cmd, uint32_t arg, uint32_t *out_r3)
{
    REG32(SD_ARG) = arg;
    REG32(SD_CMD) = cmd;
    REG32(SD_CTL) = 0x00b1 | (host->rw_delay << 16);
    sdmmc_wait4complete(host);

    if ((REG32(SD_STATE) & CLNR))
        return -ENODEV;

    if (out_r3) {
        uint32_t rspbuf0 = REG32(SD_RSPBUF0);
        uint32_t rspbuf1 = REG32(SD_RSPBUF1);
        *out_r3 = (rspbuf0 >> 8) | (rspbuf1 << 24);
    }

    return 0; /* Skip CRC7 check */
}

static int sdmmc_send_cmd_r6(sdmmc_host *host, uint8_t cmd,
                             uint32_t arg, uint16_t *rca, uint16_t *status)
{
    uint32_t r6combined;

    int ret = sdmmc_send_cmd_r1(host, cmd, arg, &r6combined);
    if (ret)
        return ret;
    if (rca)
        *rca = r6combined >> 16;
    if (status)
        *status = r6combined;
    return 0;
}

static int sdmmc_send_cmd_r7(sdmmc_host *host, uint8_t cmd, uint32_t arg, sd_r7_rsp_t *out_r7)
{
    uint32_t r7combined;

    int ret = sdmmc_send_cmd_r1(host, cmd, arg, &r7combined);
    if (ret)
        return ret;

    if (out_r7) {
        out_r7->echoback = r7combined & 0xff;
        out_r7->voltage_accepted = (r7combined >> 8) & 0x0f;
        out_r7->reserved_bits = r7combined >> 12;
    }
    return 0;
}


sdmmc_host_t sdmmc_get_host_instance(int index)
{
    if (index >= (int)NUM_INSTANCES(sds))
        return NULL;
    sds[index].instance = index;
    return &sds[index];
}

int sdmmc_host_init(sdmmc_host_t phost, uint32_t max_freq, uint8_t max_bus_width)
{
    sdmmc_host *host = phost;
    sdmmc_card_t *card = sdmmc_get_card_for_host(host);
    if (host->instance >= NUM_INSTANCES(sds))
        return -EINVAL;

    if (max_bus_width != 0 && max_bus_width != 1 && max_bus_width != 4 && max_bus_width != 8)
        return -EINVAL;

    card->state = CARD_STATE_UNKNOWN;
    host->hw_instance = def_sds[host->instance].hw_instance;
    host->max_bus_width = def_sds[host->instance].max_bus_width;
    if (host->max_bus_width > max_bus_width && max_bus_width)
        host->max_bus_width = max_bus_width;
    host->alt_clk_pin = def_sds[host->instance].alt_clk_pin;
    host->current_bus_width = 1;
    host->max_freq = def_sds[host->instance].max_freq;
    if (host->max_freq > max_freq && max_freq)
        host->max_freq = max_freq;

    sdmmc_host_hwinit(host->hw_instance);
    return 0;
}

sdmmc_card_t *sdmmc_get_card_for_host(sdmmc_host_t phost)
{
    sdmmc_host *host = phost;

    if (host->instance >= NUM_INSTANCES(cards))
        return NULL;

    cards[host->instance].host = phost;
    return &cards[host->instance];
}

static void sdmmc_card_reset_state(sdmmc_card_t *card)
{
    card->is_detected = false;
    card->is_sd = false;
    card->is_mmc = false;
    card->is_sdhc = false;
    card->rca = 0;
    card->current_bus_width = 1;
    card->state = CARD_STATE_UNKNOWN;
    card->scr_valid = false;
}

int sdmmc_card_reset(sdmmc_card_t *card)
{
    sdmmc_host *host = card->host;

    host->current_bus_width = 1;

    sdmmc_card_reset_state(card);

    sdmmc_switch_mf_pins(host);
    sdmmc_host_switch_freq(host, 400000);

    sdmmc_send_clock_cyles(host, 80);

    (void) sdmmc_send_cmd_r3(host, CMD0, 0, NULL);

    sdmmc_send_clock_cyles(host, 80);

    sd_r7_rsp_t r7;
    int ret = sdmmc_send_cmd_r7(host, CMD8, 0x1aa, &r7);
    if (ret) {
        /* No card or maybe SD ver 1.x or MMC */
        /* TODO SDv1, MMC */
        return ret;
    }

    if (r7.echoback != 0xaa)
        return -EIO;

    /* SDC Ver.2+ card */
    if (r7.voltage_accepted != 0x01) {
        card->state = CARD_STATE_INACTIVE;
    } else {
        card->state = CARD_STATE_IDLE;
    }
    card->is_detected = true;
    card->is_sd = true;

    return ret;
}

int sdmmc_card_identify(sdmmc_card_t *card)
{
    sdmmc_host *host = card->host;

    if (!card->is_detected)
        return -ENODEV;

    if (!card->is_sd || card->is_mmc)
        return -ENOTSUP;

    if (card->state != CARD_STATE_IDLE)
        return -EINVAL;

    sdmmc_switch_mf_pins(host);

    int timeout = 1000;

    uint32_t r3rsp;
    do {
        int ret = sdmmc_send_cmd_r1(host, CMD55, 0, NULL);
        if (ret) {
            if (ret == -ENODEV)
                sdmmc_card_reset_state(card);
            return ret;
        }

        ret = sdmmc_send_cmd_r3(host, ACMD41, 0x40ff8000, &r3rsp);
        if (ret)
            return ret;
        timeout--;
    } while ((r3rsp & BIT(31)) == 0 && timeout); // init complete when bit31 is 1.

    if (timeout == 0)
        return -ETIMEDOUT;

    card->state = CARD_STATE_READY;
    /* CMD58 might not be supported, thus omitted */

    if ((r3rsp & BIT(30)) != 0) {
        card->is_sdhc = true;
    }

    /* actual identify routine */
    int ret = sdmmc_send_cmd_r2(host, CMD2, 0, &card->cid);
    if (ret) {
        if (ret == -ENODEV)
            sdmmc_card_reset_state(card);
        return ret;
    }

    card->state = CARD_STATE_IDENTIFICATION;

    ret = sdmmc_send_cmd_r6(host, CMD3, 0x10aa0000, &card->rca, NULL);
    if (ret) {
        if (ret == -ENODEV)
            sdmmc_card_reset_state(card);
        return ret;
    }

    card->state = CARD_STATE_STANDBY;

    /* NOTE: Not related to identify, but it is the
     * only point in code where CSD can be achieved */
    ret = sdmmc_send_cmd_r2(host, CMD9, card->rca << 16, &card->csd);
    if (ret) {
        if (ret == -ENODEV)
            sdmmc_card_reset_state(card);
    }

    return ret;
}

int sdmmc_card_select(sdmmc_card_t *card)
{
    sdmmc_host *host = card->host;

    if (!card->is_detected)
        return -ENODEV;

    if (!card->is_sd || card->is_mmc)
        return -ENOTSUP;

    if (card->state != CARD_STATE_STANDBY)
        return -EINVAL;

    sdmmc_switch_mf_pins(host);

    uint32_t status;
    int ret = sdmmc_send_cmd_r1b(host, CMD7, card->rca << 16, &status);
    if (ret) {
        if (ret == -ENODEV)
            sdmmc_card_reset_state(card);
        return ret;
    }
    /* TODO check status */
    card->state = CARD_STATE_TRANSFER;

    sdmmc_host_switch_freq(host, host->max_freq);

    ret = sdmmc_send_cmd_r1(host, CMD55, card->rca << 16, NULL);
    if (ret) {
        if (ret == -ENODEV)
            sdmmc_card_reset_state(card);
        return ret;
    }
    ret = sdmmc_send_cmd_r1_with_data_read(host, ACMD51, 0, NULL, sizeof(card->scr), (uint8_t *)&card->scr);
    if (ret) {
        if (ret == -ENODEV)
            sdmmc_card_reset_state(card);
        return ret;
    }
    card->scr.raw_be64 = __builtin_bswap64(card->scr.raw_be64);
    card->scr_valid = true;
    uint8_t max_supported_bw = host->max_bus_width;

    /* SD supports bus widths 1 and 4 */
    if (card->is_sd && max_supported_bw > 4)
        max_supported_bw = 4;

    /* SD card does not support bus width 4 */
    if (max_supported_bw == 4 && (card->scr.sd_bus_widths & 4) == 0)
        max_supported_bw = 1;

    uint32_t arg = max_supported_bw == 4 ? 0x02 : 0x00;
    ret = sdmmc_send_cmd_r1(host, CMD55, card->rca << 16, NULL);
    if (ret) {
        if (ret == -ENODEV)
            sdmmc_card_reset_state(card);
        return ret;
    }
    ret = sdmmc_send_cmd_r1(host, ACMD6, arg, NULL);
    if (ret) {
        if (ret == -ENODEV)
            sdmmc_card_reset_state(card);
        return ret;
    }

    host->current_bus_width = max_supported_bw;

    return ret;
}

void sdmmc_card_deselect(sdmmc_host_t phost)
{
    sdmmc_host *host = phost;

    sdmmc_switch_mf_pins(host);
    host->current_bus_width = 1;
    sdmmc_switch_mf_pins(host);
    sdmmc_host_switch_freq(host, 400000);

    /* TODO MMC */
    sdmmc_send_cmd_r1b(host, CMD7, 0, NULL);

    sdmmc_card_t *card = sdmmc_get_card_for_host(host);
    if (card->state == CARD_STATE_TRANSFER || card->state == CARD_STATE_SENDING)
        card->state = CARD_STATE_STANDBY;
}

int sdmmc_card_read_single_page(sdmmc_card_t *card, uint32_t offset_sectors, uint8_t *out_data)
{
    sdmmc_host *host = card->host;

    if (!card->is_detected)
        return -ENODEV;

    if (!card->is_sd || card->is_mmc)
        return -ENOTSUP;

    if (card->state != CARD_STATE_TRANSFER)
        return -EINVAL;

    sdmmc_switch_mf_pins(host);

    uint32_t offset = card->is_sdhc ? offset_sectors : offset_sectors * 512;

    int ret = sdmmc_send_cmd_r1_with_data_read(host, CMD17, offset, NULL, 512, out_data);
    if (ret) {
        if (ret == -ENODEV)
            sdmmc_card_reset_state(card);
    }
    return ret;
}

int sdmmc_card_read_multiple_pages(sdmmc_card_t *card, uint32_t offset_sectors, uint32_t n_pages, uint8_t *out_data)
{
    sdmmc_host *host = card->host;

    if (!card->is_detected)
        return -ENODEV;

    if (!card->is_sd || card->is_mmc)
        return -ENOTSUP;

    if (card->state != CARD_STATE_TRANSFER)
        return -EINVAL;

    while (n_pages > MAX_BLK_NUM) {
        int ret = sdmmc_card_read_multiple_pages(card, offset_sectors, MAX_BLK_NUM, out_data);
        if (ret)
            return ret;
        n_pages -= MAX_BLK_NUM;
        offset_sectors += MAX_BLK_NUM;
        out_data += 512 * MAX_BLK_NUM;
        REG32(RTC_WDCTL) |= 1;
    }

    sdmmc_switch_mf_pins(host);

    uint32_t offset = card->is_sdhc ? offset_sectors : offset_sectors * 512;

    int ret = sdmmc_send_cmd_r1_with_data_read(host, CMD18, offset, NULL, 512 * n_pages, out_data);
    (void) sdmmc_send_cmd_r1b(host, CMD12, 0, NULL);

    if (ret) {
        if (ret == -ENODEV)
            sdmmc_card_reset_state(card);
    }
    return ret;
}

int sdmmc_card_write_single_page(sdmmc_card_t *card, uint32_t offset_sectors, const uint8_t *data)
{
    sdmmc_host *host = card->host;

    if (!card->is_detected)
        return -ENODEV;

    if (!card->is_sd || card->is_mmc)
        return -ENOTSUP;

    if (card->state != CARD_STATE_TRANSFER)
        return -EINVAL;

    sdmmc_switch_mf_pins(host);

    uint32_t offset = card->is_sdhc ? offset_sectors : offset_sectors * 512;

    int ret = sdmmc_send_cmd_r1_with_data_write(host, CMD24, offset, NULL, 512, data);
    if (ret) {
        if (ret == -ENODEV)
            sdmmc_card_reset_state(card);
    }
    return ret;
}


int sdmmc_card_write_multiple_pages(sdmmc_card_t *card, uint32_t offset_sectors, uint32_t n_pages, const uint8_t *data)
{
    sdmmc_host *host = card->host;

    if (!card->is_detected)
        return -ENODEV;

    if (!card->is_sd || card->is_mmc)
        return -ENOTSUP;

    if (card->state != CARD_STATE_TRANSFER)
        return -EINVAL;

    sdmmc_switch_mf_pins(host);

    uint32_t offset = card->is_sdhc ? offset_sectors : offset_sectors * 512;

    int ret = sdmmc_send_cmd_r1_with_data_write(host, CMD25, offset, NULL, n_pages * 512, data);
    (void) sdmmc_send_cmd_r1b(host, CMD12, 0, NULL);

    if (ret) {
        if (ret == -ENODEV)
            sdmmc_card_reset_state(card);
    }
    return ret;
}
