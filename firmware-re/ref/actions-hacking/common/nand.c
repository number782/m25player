#include "nand.h"
#include "timer.h"
#include "uart.h"


#if SOC_FAMILY(SOC_VERSION) == SOC_FAMILY_ATJ225x

/* TODO */

#elif SOC_FAMILY(SOC_VERSION) == SOC_FAMILY_ATJ227x

static int dma_channel = -1;
static int page_programming = 0;
static nand_chip_config_t active_config = { 0 };

static inline int NAND_chip_wait_for_ready(int timeout)
{
    timeout *= 1;
    while (timeout--) {
        if ((REG32(NAND_STAT) & BIT(31)) == 0) {
            break;
        }
    }
    return timeout;
}

static inline int NAND_chip_wait_for_busy(int timeout)
{
    timeout *= 1;
    while (timeout--) {
        if ((REG32(NAND_STAT) & BIT(31)) != 0) {
            break;
        }
    }
    return timeout;
}

static int NAND_wait_for_data_to_get(int timeout)
{
    timeout *= 1;
    while (timeout--) {
         if ((REG32(NAND_STAT) & BIT(4)) != 0)
             break;
    }
    return timeout;
}

static int NAND_wait_for_controller_ready(int timeout)
{
    timeout *= 1;
    while (timeout--) {
         if ((REG32(NAND_STAT) & BIT(3)) != 0)
             return 0;
    }
    return -1;
}


int NAND_controller_init(const nand_controller_config_t *cfg)
{
    uint32_t mul, div, clk_mhz;
    if (cfg->bus_width != 8)
        return -1;

    if (cfg->dma_channel >= 6)
        return -1;

    if (cfg->clock_freq == 0)
        return -1;

    clk_mhz = cfg->clock_freq / 1000 / 1000;
    if (clk_mhz == 0)
        return -1;
    else if (clk_mhz <= 15) {
        mul = 8;
        div = 3;
    } else if (clk_mhz <= 33) {
        mul = 4;
        div = 2;
    } else if (clk_mhz <= 180) {
        mul = 2;
        div = 1;
    } else {
        mul = 1;
        div = 0;
    }
#if 0 /* Highly likely source is 24MHz aka ExtCLK but might be CorePLL as well */
    REG32(CMU_COREPLL) |= BIT(12);
    REG32(CMU_NANDCLK) = BIT(4);
#else
    REG32(CMU_NANDCLK) = div;
    REG32(CMU_NANDPLL) = (clk_mhz * mul / 6) | BIT(8);
#endif

    REG32(CMU_DEVCLKEN) |= BIT(9) | BIT(8) | BIT(26); // NAND, DMA, GPIO

    REG32(PAD_DRV0) = (REG32(PAD_DRV0) & 0xfff00000) | 0x55955;

    REG32(MFP_CTL1) |= BIT(31);
    REG32(MFP_CTL0) &= 0xfffc2000;

    REG32(NAND_CTL) = BIT(4) | BIT(3) | BIT(2) | BIT(0);
    REG32(NAND_FSM_START) = 0;
    REG32(NAND_REG_5C)  = 0x840148c9;
    REG32(NAND_UDATAC3) = 0xffffffff;
    REG32(NAND_UDATAC2) = 0xffffffff;
    REG32(NAND_UDATAC1) = 0xffffffff;
    REG32(NAND_UDATAC0) = 0xffffffff;

    if (cfg->dma_channel >= 4)
        REG32(NAND_CTL) |= BIT(8);
    REG32(DMA_CTL) |= BIT(cfg->dma_channel);
    REG32(DMA_IRQEN) = 0;
    REG32(DMA_IRQPD) = 0xffffffff;

    page_programming = 0;
    dma_channel = cfg->dma_channel;
    return NAND_chip_wait_for_ready(135) < 0;
}

int NAND_chip_reset(void)
{
    REG32(NAND_CMD_FSM0) = 0xff;
    REG32(NAND_CMD_FSM_CTL0) = 0x60;
    REG32(NAND_FSM_START) = 1;
    NAND_chip_wait_for_busy(100);

    page_programming = 0;
    return NAND_chip_wait_for_ready(135) < 0;
}

int NAND_chip_read_id(uint8_t *out_id)
{
    /* not allowed because it updates ROWADDR0 */
    if (page_programming)
        return -1;

    REG32(NAND_COLADDR)  = 0;
    REG32(NAND_ROWADDR0) = 0;
    REG32(NAND_ROWADDR1) = 0;
    REG32(NAND_CFG) &= 0xffffff8f;
    REG32(NAND_BC) = 8;
    REG32(NAND_CMD_FSM0) = 0x90;
    /* NOTE: R1R2R3 address in use, instead of R1 */
    REG32(NAND_CMD_FSM_CTL0) = 0x69;
    REG32(NAND_FSM_START) = 1;
    if (NAND_wait_for_data_to_get(32) < 0)
        return -1;

    uint8_t *id = out_id;
    uint32_t tmp = REG32(NAND_DATA);
    *id++ = tmp;
    tmp >>= 8;
    *id++ = tmp;
    tmp >>= 8;
    *id++ = tmp;
    tmp >>= 8;
    *id++ = tmp;
    tmp = REG32(NAND_DATA);
    *id++ = tmp;
    tmp >>= 8;
    *id++ = tmp;
    tmp >>= 8;
    *id++ = tmp;
    tmp >>= 8;
    *id = tmp;

    return 0;
}

int NAND_chip_get_status(void)
{
    /* not allowed because it updates ROWADDR0 */
    if (page_programming)
        return -1;

    REG32(NAND_COLADDR)  = 0;
    REG32(NAND_ROWADDR0) = 0;
    REG32(NAND_ROWADDR1) = 0;
    REG32(NAND_CFG) &= 0xffffff8f;
    REG32(NAND_BC) = 1;
    REG32(NAND_CMD_FSM0) = 0x70;
    REG32(NAND_CMD_FSM_CTL0) = 0x61;
    REG32(NAND_FSM_START) = 1;

    if (NAND_wait_for_data_to_get(16) < 0)
        return -1;

    int status = REG32(NAND_DATA) & 0xff;
    return status;
}

int NAND_chip_configure(const nand_chip_config_t *cfg)
{
    if (cfg->pages_per_block == 0 || cfg->blocks_count == 0)
        return -1;

    if (cfg->oob_size == 0 || cfg->sector_size == 0)
        return -1;

    if (cfg->page_size == 0 || cfg->page_size % cfg->sector_size != 0)
        return -1;

#if 1
    active_config.blocks_count = cfg->blocks_count;
    active_config.oob_size = cfg->oob_size;
    active_config.page_size = cfg->page_size;
    active_config.pages_per_block = cfg->pages_per_block;
    active_config.sector_size = cfg->sector_size;
#else
    /* no memcpy though */
    active_config = *cfg;
#endif
    return 0;
}


static inline void NAND_set_row(const nand_chip_config_t* cfg,
                         uint32_t block, uint32_t page)
{
    REG32(NAND_ROWADDR0) = cfg->pages_per_block * block + page;
    REG32(NAND_ROWADDR1) = 0;
}

#define NAND_FLAGS_ECC_BITS (7 << 1)
#define NAND_FLAGS_UDATA_BITS (7 << 4)

static inline void NAND_set_col(const nand_chip_config_t* cfg,
                                uint32_t offset, nand_read_flags_t flags)
{
    uint32_t oob_per_sector = 0;
    REG32(NAND_COLADDR) = offset;
    switch (flags & NAND_FLAGS_ECC_BITS) {
        case NAND_RF_BCH12: oob_per_sector =  14; break;
        case NAND_RF_BCH24: oob_per_sector =  42; break;
        case NAND_RF_BCH40: oob_per_sector =  70; break;
        case NAND_RF_BCH60: oob_per_sector = 106; break;
        default:
            break;
    }
    switch (flags & NAND_FLAGS_UDATA_BITS) {
        case NAND_RF_UDAT2: oob_per_sector += 2; break;
        case NAND_RF_UDAT4: oob_per_sector += 4; break;
        case NAND_RF_UDAT6: oob_per_sector += 6; break;
        case NAND_RF_UDAT8: oob_per_sector += 8; break;
        case NAND_RF_NOUDAT:
            /* HACK No way found to omit user data completely if ECC enabled */
            if (flags & NAND_FLAGS_ECC_BITS)
                oob_per_sector += 2;
            break;
        default:
            break;
    }

    uint32_t in_oob_offs = oob_per_sector * (offset / cfg->sector_size);
    REG32(NAND_COLADDR) = offset | ((cfg->page_size + in_oob_offs) << 16);
}

static void NAND_dma_setup_for_read(int dmach, uint8_t *mem, uint32_t sz)
{
    if (((uintptr_t)mem & 0x10000000) == 0)
        REG32(DMACH_MODE(dmach)) = 0x120054; // to DRAM
    else
        REG32(DMACH_MODE(dmach)) = 0x40054;  // to IRAM
    REG32(DMACH_SRC(dmach)) = (NAND_DATA) & 0x1fffffff;
    REG32(DMACH_DST(dmach)) = (uintptr_t)mem & 0x1fffffff;
    REG32(DMACH_CNT(dmach)) = sz;
}

static void NAND_dma_setup_for_write(int dmach, const uint8_t *mem, uint32_t sz)
{
    if (((uintptr_t)mem & 0x10000000) == 0)
        REG32(DMACH_MODE(dmach)) = 0x540012; // from DRAM
    else
        REG32(DMACH_MODE(dmach)) = 0x540004; // from IRAM
    REG32(DMACH_DST(dmach)) = (NAND_DATA) & 0x1fffffff;
    REG32(DMACH_SRC(dmach)) = (uintptr_t)mem & 0x1fffffff;
    REG32(DMACH_CNT(dmach)) = sz;
}

static inline void NAND_dma_start(int dmach)
{
    REG32(DMACH_CMD(dmach)) = 1;
}

static int NAND_wait_for_dma_done(int dmach, int timeout)
{
    while (timeout--) {
         if ((REG32(DMACH_CMD(dmach)) & BIT(0)) == 0)
             break;
    }
    return timeout;
}

int NAND_chip_read_params_page(uint8_t *out_params)
{
    /* not allowed because it updates ROWADDR0 */
    if (page_programming)
        return -1;

    REG32(NAND_COLADDR)  = 0;
    REG32(NAND_ROWADDR0) = 0;
    REG32(NAND_ROWADDR1) = 0;
    NAND_dma_setup_for_read(dma_channel, out_params, 256);
    REG32(NAND_BC) = 256;

    /* read parameter page ECh */
    REG32(NAND_CMD_FSM0) = 0xec;
    /* NOTE: R1R2R3 address in use, instead of R1 */
    REG32(NAND_CMD_FSM_CTL0) = 0x68;
    REG32(NAND_FSM_START) = 1;
    NAND_chip_wait_for_busy(10);
    NAND_chip_wait_for_ready(100);

    // NOTE workaround for MT29F64G08
    // chip releases #BUSY even when data isn't ready to read
    delay_us(50);

    REG32(NAND_CMD_FSM0) = 0;
    REG32(NAND_CMD_FSM_CTL0) = 0x41;
    REG32(NAND_FSM_START) = 1;

    NAND_dma_start(dma_channel);
    if (NAND_wait_for_dma_done(dma_channel, 1000) < 0)
        return -1;

    if (NAND_chip_wait_for_ready(100) < 0)
        return -1;

    return 0;
}

int NAND_chip_read_sector(uint32_t block, uint32_t page, uint32_t offset,
                          uint8_t *out_sector, nand_read_flags_t flags)
{
    uint32_t cfg;

    /* not allowed because it updates ROWADDR0 */
    if (page_programming && (flags & NAND_RF_SKIP_READ) == 0)
        return -1;

    if (active_config.blocks_count == 0 ||
        active_config.pages_per_block == 0 ||
        active_config.page_size == 0 ||
        active_config.sector_size == 0)
        return -1;

    if (block >= active_config.blocks_count)
        return -1;
    if (page >= active_config.pages_per_block)
        return -1;
    if (offset >= active_config.page_size)
        return -1;
    if (offset % active_config.sector_size)
        return -1;

    NAND_set_row(&active_config, block, page);
    NAND_set_col(&active_config, offset, flags);

    switch (flags & NAND_FLAGS_ECC_BITS) {
        case NAND_RF_BCH12: cfg = 0; break;
        case NAND_RF_BCH24: cfg = 1; break;
        case NAND_RF_BCH40: cfg = 2; break;
        case NAND_RF_BCH60: cfg = 3; break;
        case NAND_RF_NOECC: cfg = 0; break;
        default:
            return -1;
    }
    switch (flags & NAND_FLAGS_UDATA_BITS) {
        case NAND_RF_NOUDAT:
        case NAND_RF_UDAT2: cfg |= (0 << 8); break;
        case NAND_RF_UDAT4: cfg |= (1 << 8); break;
        case NAND_RF_UDAT6: cfg |= (2 << 8); break;
        case NAND_RF_UDAT8: cfg |= (3 << 8); break;
        default:
            return -1;
    }

    /* unknown meaning yet, works with 3 << 4 too, writing unaffected */
    cfg |= (2 << 4);
    REG32(NAND_CFG) = (REG32(NAND_CFG) & 0xfffffc8c) | cfg;

    NAND_dma_setup_for_read(dma_channel, out_sector, active_config.sector_size);
    REG32(NAND_BC) = active_config.sector_size;

    if ((flags & NAND_RF_SKIP_READ) == 0) {
        /* page read 00h-30h */
        REG32(NAND_CMD_FSM0) = 0x3000;
        REG32(NAND_CMD_FSM_CTL0) = 0x626c; /* 0x606c don't work */
        REG32(NAND_FSM_START) = 1;
        NAND_wait_for_controller_ready(100);
        NAND_chip_wait_for_ready(1000);
    }

    /* random data read 05h-E0h */
    if (flags & (NAND_FLAGS_ECC_BITS | NAND_FLAGS_UDATA_BITS)) {
        REG32(NAND_CMD_FSM0) = 0xe005e005;
        REG32(NAND_CMD_FSM_CTL0) = 0x71746164;
        REG32(NAND_UDATAC0) = 0xffffffff;
        REG32(NAND_UDATAC1) = 0xffffffff;
    } else {
        REG32(NAND_CMD_FSM0) = 0xe005;
        REG32(NAND_CMD_FSM_CTL0) = 0x6164;
    }

    uint32_t start = BIT(0);
    if (flags & NAND_FLAGS_ECC_BITS)
        start |= BIT(2);
    if (flags & NAND_RF_DESCRAMBLE)
        start |= BIT(4) | BIT(3);

    REG32(NAND_FSM_START) = start;

    NAND_dma_start(dma_channel);
    if (NAND_wait_for_dma_done(dma_channel, 10000) < 0)
        return -1;

    if (NAND_chip_wait_for_ready(1000) < 0)
        return -1;

    if (flags & NAND_FLAGS_ECC_BITS) {
        uint32_t ecc_errs = REG32(NAND_ECCST0) & 0xff;
        switch (flags & NAND_FLAGS_ECC_BITS) {
            case NAND_RF_BCH12:
                if (ecc_errs >= 6)
                    return -2;
                break;
            case NAND_RF_BCH24:
                if (ecc_errs >= 20)
                    return -2;
                break;
            case NAND_RF_BCH40:
                if (ecc_errs >= 28)
                    return -2;
                break;
            case NAND_RF_BCH60:
                if (ecc_errs >= 35)
                    return -2;
                break;
            default:
                break;
        }
        /* HACK no way to disable user data if ECC enabled */
        if ((flags & NAND_FLAGS_UDATA_BITS) == 0) {
            REG32(NAND_UDATAC0) = ~0U;
            REG32(NAND_UDATAC1) = ~0U;
        }
    }
    return 0;
}

int NAND_chip_read_oob(uint32_t block, uint32_t page, uint8_t *buffer,
                       uint32_t bufsz, bool skip_read)
{
    /* not allowed because it updates ROWADDR0 */
    if (page_programming && !skip_read)
        return -1;

    if (active_config.blocks_count == 0 ||
        active_config.pages_per_block == 0 ||
        active_config.page_size == 0 ||
        active_config.sector_size == 0 ||
        active_config.oob_size == 0)
        return -1;

    if (block >= active_config.blocks_count)
        return -1;
    if (page >= active_config.pages_per_block)
        return -1;

    NAND_set_row(&active_config, block, page);
    NAND_set_col(&active_config, 0, NAND_RF_RAW);

    REG32(NAND_COLADDR) |= active_config.page_size << 16;
    /* bits[6:4] unknown meaning yet, works with 3 << 4 too, writing unaffected */
    REG32(NAND_CFG) = (REG32(NAND_CFG) & 0xfffffc8c) | (0 << 8) | (2 << 4) | 0;

    if (bufsz > active_config.oob_size)
        bufsz = active_config.oob_size;
    NAND_dma_setup_for_read(dma_channel, buffer, bufsz);
    REG32(NAND_BC) = bufsz;

    /* page read 00h-30h */
    if (!skip_read) {
        REG32(NAND_CMD_FSM0) = 0x3000;
        /* with 0x606c reading oob data failed */
        REG32(NAND_CMD_FSM_CTL0) = 0x626c;
        REG32(NAND_FSM_START) = 1;
        NAND_wait_for_controller_ready(100);
        NAND_chip_wait_for_ready(1000);
    }

    REG32(NAND_CMD_FSM0) = 0xe005;
    REG32(NAND_CMD_FSM_CTL0) = 0x6174;
    REG32(NAND_FSM_START) = 1;

    NAND_dma_start(dma_channel);
    if (NAND_wait_for_dma_done(dma_channel, 10000) < 0)
        return -1;

    return NAND_chip_wait_for_ready(1000) < 0;
}

int NAND_chip_erase_block(uint32_t block)
{
    /* not allowed because it updates ROWADDR0 */
    if (page_programming)
        return -1;

    if (active_config.blocks_count == 0 ||
        active_config.pages_per_block == 0 ||
        active_config.page_size == 0 ||
        active_config.sector_size == 0)
        return -1;

    if (block >= active_config.blocks_count)
        return -1;

    NAND_set_row(&active_config, block, 0);
    NAND_set_col(&active_config, 0, NAND_RF_RAW);

    /* block erase 60h-D0h */
    REG32(NAND_CMD_FSM0) = 0xd060;
    REG32(NAND_CMD_FSM_CTL0) = 0x6068;
    REG32(NAND_FSM_START) = 1;
    if (NAND_wait_for_controller_ready(100))
        return -1;
    if (NAND_chip_wait_for_ready(10000) < 0)
        return -1;

    int status = NAND_chip_get_status();
    if (status < 0 || (status & 1) != 0)
        return -1;

    return 0;
}

int NAND_chip_program_page_start(uint32_t block, uint32_t page)
{
    if (page_programming) // already started
        return -1;

    if (active_config.blocks_count == 0 ||
        active_config.pages_per_block == 0 ||
        active_config.page_size == 0 ||
        active_config.sector_size == 0)
        return -1;

    if (block >= active_config.blocks_count)
        return -1;
    if (page >= active_config.pages_per_block)
        return -1;

    NAND_set_row(&active_config, block, page);
    NAND_set_col(&active_config, 0, NAND_RF_RAW);

    /* serial data input 80h */
    REG32(NAND_CMD_FSM0) = 0x80;
    REG32(NAND_CMD_FSM_CTL0) = 0x6c;
    REG32(NAND_FSM_START) = 1;
    if (NAND_wait_for_controller_ready(100))
        return -1;
    if (NAND_chip_wait_for_ready(10000) < 0)
        return -1;

    page_programming = 1;
    return 0;
}

static inline nand_read_flags_t to_read_flags(nand_write_flags_t in)
{
    return (nand_read_flags_t)in;
}

int NAND_chip_write_sector(uint32_t offset, const uint8_t *data,
                           nand_write_flags_t flags)
{
    uint32_t cfg;

    if (!page_programming)
        return -1;

    if (active_config.blocks_count == 0 ||
        active_config.pages_per_block == 0 ||
        active_config.page_size == 0 ||
        active_config.sector_size == 0)
        return -1;

    if (offset >= active_config.page_size + active_config.oob_size)
        return -1;
    if ((flags & (NAND_WF_SCRAMBLE | NAND_FLAGS_ECC_BITS)) != 0
        && (offset % active_config.sector_size || offset >= active_config.page_size))
        return -1;

    NAND_set_col(&active_config, offset, to_read_flags(flags));

    switch (flags & NAND_FLAGS_ECC_BITS) {
        case NAND_WF_BCH12: cfg = 0; break;
        case NAND_WF_BCH24: cfg = 1; break;
        case NAND_WF_BCH40: cfg = 2; break;
        case NAND_WF_BCH60: cfg = 3; break;
        case NAND_WF_NOECC: cfg = 0; break;
        default:
            return -1;
    }

    /* NB: this assumes that NAND_UDATACx registers alrady filled */
    switch (flags & NAND_FLAGS_UDATA_BITS) {
        case NAND_WF_NOUDAT:
        /* HACK no way to disable user data if ECC enabled */
            REG32(NAND_UDATAC0) = ~0U;
            REG32(NAND_UDATAC1) = ~0U;
            /* fall through */
        case NAND_WF_UDAT2: cfg |= (0 << 8); break;
        case NAND_WF_UDAT4: cfg |= (1 << 8); break;
        case NAND_WF_UDAT6: cfg |= (2 << 8); break;
        case NAND_WF_UDAT8: cfg |= (3 << 8); break;
        default:
            return -1;
    }

    REG32(NAND_CFG) = (REG32(NAND_CFG) & 0xfffffcfc) | cfg;

    NAND_dma_setup_for_write(dma_channel, data, active_config.sector_size);
    REG32(NAND_BC) = active_config.sector_size;

    /* random data input 85h */
    if (flags & (NAND_FLAGS_ECC_BITS | NAND_FLAGS_UDATA_BITS)) {
        REG32(NAND_CMD_FSM0) = 0x8585;
        REG32(NAND_CMD_FSM_CTL0) = 0x7565;
    } else {
        REG32(NAND_CMD_FSM0) = 0x85;
        REG32(NAND_CMD_FSM_CTL0) = 0x65;
    }

    uint32_t start = BIT(1) | BIT(0);
    if (flags & NAND_FLAGS_ECC_BITS)
        start |= BIT(2);
    if (flags & NAND_RF_DESCRAMBLE)
        start |= BIT(4) | BIT(3);

    REG32(NAND_FSM_START) = start;

    NAND_dma_start(dma_channel);
    if (NAND_wait_for_dma_done(dma_channel, 10000) < 0)
        return -1;

    if (NAND_chip_wait_for_ready(1000) < 0)
        return -1;
    return 0;
}


int NAND_chip_program_page_finish(void)
{
    if (!page_programming)
        return -1;

    /* page program 10h */
    REG32(NAND_CMD_FSM0) = 0x10;
    REG32(NAND_CMD_FSM_CTL0) = 0x60;
    REG32(NAND_FSM_START) = 1;

    if (NAND_chip_wait_for_busy(100) < 0)
        return -1;
    if (NAND_chip_wait_for_ready(10000) < 0)
        return -1;

    page_programming = 0;

    int status = NAND_chip_get_status();
    if (status < 0 || (status & 1) != 0)
        return -1;

    return 0;
}

void NAND_chip_get_user_data(uint8_t *out_data)
{
    uint32_t tmp = REG32(NAND_UDATAC0);
    *out_data++ = tmp;
    tmp >>= 8;
    *out_data++ = tmp;
    tmp >>= 8;
    *out_data++ = tmp;
    tmp >>= 8;
    *out_data++ = tmp;

    tmp = REG32(NAND_UDATAC1);
    *out_data++ = tmp;
    tmp >>= 8;
    *out_data++ = tmp;
    tmp >>= 8;
    *out_data++ = tmp;
    tmp >>= 8;
    *out_data = tmp;
}

int NAND_chip_set_user_data(const uint8_t *data, uint32_t size)
{
    if (size >= 8)
        return -1;

    uint32_t data0 = ~0U;
    uint32_t data1 = ~0U;

    int idx = 0;
    while (size && idx < 4) {
        data0 <<= 8;
        data0 |= data[idx];
        size--;
        idx++;
    }

    while (size) {
        data1 <<= 8;
        data1 |= data[idx];
        size--;
        idx++;
    }

    REG32(NAND_UDATAC0) = __builtin_bswap32(data0);
    REG32(NAND_UDATAC1) = __builtin_bswap32(data1);
    return 0;
}


const nand_controller_config_t nand_default_config = {
    .clock_freq = 72 * 1000 * 1000,
    .bus_width  = 8,
    .dma_channel = 1,
};

const nand_chip_config_t mt29f64g08c_config = {
    .page_size = 8192,
    .pages_per_block = 256,
    .blocks_count = 4096,
    .oob_size = 744,
    .sector_size = 1024,
};

#endif
