#include "dram.h"
#include "timer.h"
#include "cmu.h"

static uint32_t capacity = 0;

#if SOC_FAMILY(SOC_VERSION) == SOC_FAMILY_ATJ225x

static void dram_determine_capacity(void)
{
  volatile uint16_t *RAM_000000 = (volatile uint16_t *)0xa0000000;
  volatile uint16_t *RAM_000002 = (volatile uint16_t *)0xa0000002;
  volatile uint16_t *RAM_000004 = (volatile uint16_t *)0xa0000004;
  volatile uint16_t *RAM_000006 = (volatile uint16_t *)0xa0000006;
  volatile uint16_t *RAM_000008 = (volatile uint16_t *)0xa0000008;
  volatile uint16_t *RAM_3ff9fe = (volatile uint16_t *)0xa03ff9fe;
  volatile uint16_t *RAM_7ff9fe = (volatile uint16_t *)0xa07ff9fe;
  volatile uint16_t *RAM_7ffbfe = (volatile uint16_t *)0xa07ffbfe;
  volatile uint16_t *RAM_fffbfe = (volatile uint16_t *)0xa0fffbfe;
  volatile uint16_t *RAM_fffffe = (volatile uint16_t *)0xa0fffffe;

  capacity = 0 * 1024 * 1024;

  *RAM_3ff9fe = 1;
  *RAM_000000 = 1;
  *RAM_7ff9fe = 2;
  *RAM_000002 = 2;
  *RAM_7ffbfe = 3;
  *RAM_000004 = 3;
  *RAM_fffbfe = 4;
  *RAM_000006 = 4;
  *RAM_fffffe = 5;
  *RAM_000008 = 5;
  if (*RAM_000000 == *RAM_3ff9fe) {
    if (*RAM_000002 == *RAM_7ff9fe) {
      if (*RAM_000004 == *RAM_7ffbfe) {
        if (*RAM_000006 == *RAM_fffbfe) {
          if (*RAM_000008 == *RAM_fffffe) {
            capacity = 64 * 1024 * 1024;
            REG32(SDR_CTL) = (REG32(SDR_CTL) & ~0x70) | 0x50;
          }
        } else {
          if (*RAM_000008 == *RAM_fffffe) {
            capacity = 32 * 1024 * 1024;
            REG32(SDR_CTL) = (REG32(SDR_CTL) & ~0x70) | 0x40;
          }
        }
      } else {
        if (*RAM_000008 == *RAM_fffffe) {
          if (*RAM_000008 == *RAM_fffbfe) {
            capacity = 16 * 1024 * 1024;
            REG32(SDR_CTL) = (REG32(SDR_CTL) & ~0x70) | 0x30;
          }
        }
      }
    } else {
      if (*RAM_000008 == *RAM_fffffe) {
        if (*RAM_000008 == *RAM_fffbfe) {
          if (*RAM_000008 == *RAM_7ffbfe) {
            capacity = 8 * 1024 * 1024;
            REG32(SDR_CTL) = (REG32(SDR_CTL) & ~0x70) | 0x20;
          }
        }
      }
    }
  } else {
    if (*RAM_000008 == *RAM_fffffe) {
      if (*RAM_000008 == *RAM_fffbfe) {
        if (*RAM_000008 == *RAM_7ffbfe) {
          if (*RAM_000008 == *RAM_7ff9fe) {
            capacity = 2 * 1024 * 1024;
            REG32(SDR_CTL) = (REG32(SDR_CTL) & ~0x70) | 0x00;
          }
        }
      }
    }
  }
}

void dram_init(uint32_t mhz)
{
    uint32_t pll = CMU_get_core_pll_frequency() / 1000000;
    uint32_t div = (pll + mhz - 1) / mhz;
    if (div > 4)
        div = 4;
    if (div > 0)
        div--;

    uint32_t actual = CMU_get_core_pll_frequency() / 1000000 / (div + 1);

    REG32(CMU_SDRCLK) = div;
    REG32(CMU_DEVCLKEN) |= BIT(6) | BIT(5); /* GPIO & SDRAM mem & ctl */
    delay(10000);

    REG32(CMU_DEVRST) &= ~BIT(0);
    delay(10);
    REG32(CMU_DEVRST) |= BIT(0);
    delay(10);

    REG32(SDR_EN) = BIT(0);       /* enable SDRAM */
    REG32(SDR_CTL) = 0x000c0150;  /* 3.3V. 16-bit bus. 64Mb, will be tuned later. */
    REG32(SDR_MODE) = 0x00000033; /* CL=3, BL=8 */

    /* possible values are 0x707 0xa09, 0xf0c also found 0x700, 0x70f
     * and test all from 0xX00 to 0xX0f */
    if (actual > 110) {
        REG32(SDR_BASE+0x24) = 0xb0c;
    } else {
        REG32(SDR_BASE+0x24) = 0xa09;
    }

    /* sdram_freq/64000/3 where 64000 is amount of refreshes/sec (4096*1000/64)
     * datasheet says 64ms refresh period (4K Cycle)
     * not sure about /3 divisor requirement here, but seems stable without it.
     */
    REG32(SDR_RFSH)      = 0x6b6;

    REG32(SDR_REG_3C) = 2;     /* 2 works well, 3 not works but tested in BREC */
    REG32(SDR_REG_30) = 0x90519100;
    REG32(SDR_REG_34) = 0;     /* no idea, taken from adec_n63.bin */

    REG32(SDR_CMD) = 0xa0;        /* CMD power up */
    while ((REG32(SDR_STAT) & BIT(0)) == 0); /* wait for init complete */
    REG32(SDR_STAT) = BIT(0);

    REG32(SDR_CMD) = 0x14;        /* precharge all */
    while ((REG32(SDR_STAT) & BIT(0)) == 0); /* wait for init complete */
    REG32(SDR_STAT) = BIT(0);

    REG32(SDR_CMD) = 0xa2;        /* MR set */
    while ((REG32(SDR_STAT) & BIT(0)) == 0); /* wait for init complete */
    REG32(SDR_STAT) = BIT(0);

    REG32(SDR_CMD) = 0x18;        /* auto refresh */
    while ((REG32(SDR_STAT) & BIT(0)) == 0); /* wait for init complete */
    REG32(SDR_STAT) = BIT(0);

    dram_determine_capacity();
}

#elif SOC_VERSION == ATJ2273C

static const uint32_t ddr_reg18[14] = {
    0x31334121, 0x32334222, 0x32334222, 0x32334222,
    0x42334222, 0x42334222, 0x42334222, 0x53334323,
    0x53334323, 0x53334323, 0x63334333, 0x63334333,
    0x64444434, 0x64444434,
};


static const uint32_t ddr_reg1c[14] = {
    0x8e0661c4, 0x8e066222, 0x8e066280, 0x8e0672de,
    0x8e06833b, 0x8e068399, 0x8e0693f7, 0x8e06a455,
    0x8e06b4b2, 0x8e06c510, 0x8e06d56e, 0x8e06e5cc,
    0x8e06f629, 0x8e06f687 };

static const uint32_t ddr_reg20[14] = {
    0x210301c6, 0x21030222, 0x2103027e, 0x210302d9,
    0x21030335, 0x21030391, 0x220303ed, 0x22030449,
    0x220304a4, 0x22030500, 0x3203055c, 0x320305b8,
    0x32030614, 0x3203066f };

static void dram_determine_capacity(void)
{
    volatile uint32_t *noncacheable_base = (uint32_t*)(uintptr_t)0xA0000000;
    const uint32_t min_capacity = 32 * 1024 * 1024;
    const uint32_t max_capacity = min_capacity << 3;

    capacity = max_capacity;
    int ctl_cap_field = 3;
    REG32(DDR_CTL) = (REG32(DDR_CTL) & ~0x30) | (ctl_cap_field << 4);
    delay(100);
    while (capacity > min_capacity) {
        volatile uint32_t *noncacheable_halfsize =
                &noncacheable_base[capacity / sizeof(uint32_t) / 2];
        *noncacheable_base = 0x5555aaaa;
        *noncacheable_halfsize = 0xaaaa5555;
        delay(100);

        if (*noncacheable_base == 0x5555aaaa)
            break;

        capacity /= 2;
        ctl_cap_field--;
    }

    REG32(DDR_CTL) = (REG32(DDR_CTL) & ~0x30) | (ctl_cap_field << 4);
    delay(100);
}


void dram_init(uint32_t mhz)
{
    int idx = (mhz - 60) / 12;
    if (idx > 13)
        idx = 13;

#if 0
    /* TODO verify that it really don't needed
     * it might not work if launched right in boot sequence
     * while PMU isn't properly initialized by
     * vendor's code
     */

    REG32(PMU_CTL) |= BIT(10);
    REG32(PMU_CTL2) = (REG32(PMU_CTL2) & 0xffff0000) | 0x6ed5;
    REG32(PMU_CTL2) = (REG32(PMU_CTL2) & 0xfff00f0f) | 0xf90f0;
    delay(10);
    REG32(PMU_CTL2) |= BIT(23);
    delay(50);
    REG32(PMU_CTL2) = (REG32(PMU_CTL2) & 0xffff0000) | 0x9dd5;
    REG32(PMU_CTL1) |= BIT(11);
    delay(4096);
    REG32(PMU_CTL1) |= BIT(22);
    delay(10);
    REG32(PMU_VDD_CTL) = 0x00daea00;
    delay(10);
#endif

    REG32(CMU_DEVCLKEN) |= BIT(6) | BIT(5);
    delay(10);
    REG32(CMU_DDRPLL) = (idx * 2 + 10) | BIT(12);
    delay(200000);
    REG32(CMU_DEVRST) &= ~BIT(0);
    delay(10);
    REG32(CMU_DEVRST) |= BIT(0);
    delay(10);

#if 0 /* part of init sequence incl. PMU */
    REG32(PMU_CTL) &= ~BIT(10);
#endif

    REG32(DDR_CTL) = 0x00000300;
    REG32(DDR_CMD) = 0x32;
    REG32(DDR_REG_0C) = 0;
    REG32(DDR_REG_10) = 0;
    REG32(DDR_REG_14) = 0;
    REG32(DDR_DQS_DLY) = ddr_reg18[idx];
    REG32(DDR_REG_1C) = ddr_reg1c[idx];
    REG32(DDR_CLK_CFG) = ddr_reg20[idx];
    REG32(DDR_REG_28) = 0x201000ff;
    REG32(DDR_REG_30) = 0x0C0C;
    REG32(DDR_REG_34) = 0x1A1A;
    REG32(DDR_REG_38) = 0x11100c;
    REG32(DDR_REG_40) = 0x222222;
    REG32(DDR_REG_44) = 0x155;
    REG32(DDR_EN) = 1;
    REG32(DDR_REG_3C) = BIT(12);
    while (REG32(DDR_REG_3C) != BIT(12))
        ;
    REG32(DDR_REG_34) = 0x00002020;
    REG32(DDR_REG_30) = 0x00001212;

    dram_determine_capacity();
}

#elif SOC_VERSION == ATJ2273S

static const uint32_t ddr_pll[14] = {
    0x134, /* 60  = (0x130>>3+2)*6/4 */
    0x113, /* 72  = (0x110>>3+2)*6/3 */
    0x143, /* 84  = (0x140>>3+2)*6/3 */
    0x0f2, /* 96  = (0x0f0>>3+2)*6/2 */
    0x112, /* 108 = (0x110>>3+2)*6/2 */
    0x132, /* 120 = (0x130>>3+2)*6/2 */
    0x152, /* 132 = (0x150>>3+2)*6/2 */
    0x111, /* 144 = (0x110>>3+2)*6/1.5 */
    0x129, /* 156 = (0x128>>3+2)*6/1.5 */
    0x141, /* 168 = (0x140>>3+2)*6/1.5 default */
    0x159, /* 180 = (0x158>>3+2)*6/1.5 */
    0x0f0, /* 192 = (0x0f0>>3+2)*6/1 */
    0x100, /* 204 = (0x100>>3+2)*6/1 */
    0x110, /* 216 = (0x110>>3+2)*6/1 */
};

static const uint32_t ddr_maybe_ctl[14] = {
    0x34622222, 0x34622222, 0x35622222, 0x35722222,
    0x36833222, 0x36933222, 0x37A33222, 0x37B33332,
    0x38B44332, 0x39C44332, 0x39D44332, 0x39E44332,
    0x39E44442, 0x39E55443,
};

static const uint32_t ddr_maybe_cmd[14] = {
    0x8E0661C4, 0x8E066222, 0x8E066280, 0x8E0672DE,
    0x8E06833B, 0x8E068399, 0x8E0693F7, 0x8E06A455,
    0x8E06B4B2, 0x8E06C510, 0x8E06D56E, 0x8E06E5CC,
    0x8E06F629, 0x8E06F687,
};

static void dram_determine_capacity(void)
{
    volatile uint32_t *noncacheable_base = (uint32_t*)(uintptr_t)0xA0000000;
    const uint32_t min_capacity = 16 * 1024 * 1024;
    const uint32_t max_capacity = min_capacity << 3;

    capacity = max_capacity;
    int ctl_cap_field = 3;
    REG32(DDR_EN) = (REG32(DDR_EN) & ~0x30) | (ctl_cap_field << 4);
    delay(100);
    while (capacity > min_capacity) {
        noncacheable_base[0] = 0x5555aaaa;
        noncacheable_base[capacity / 2 / sizeof (uint32_t)] = 0xaaaa5555;
        delay(100);

        if (*noncacheable_base == 0x5555aaaa)
            break;

        capacity /= 2;
        ctl_cap_field--;
    }

    /* FIXME it basically doesn't work hardcode to 64Mb for now */
    if (ctl_cap_field == 3) {
      capacity = min_capacity << 2;
      ctl_cap_field = 2;
    }
    REG32(DDR_EN) = (REG32(DDR_EN) & ~0x30) | (ctl_cap_field << 4);
    delay(100);
}

void dram_init(uint32_t mhz)
{
    int idx = (mhz - 60) / 12;
    if (idx > 13)
        idx = 13;

#if 0
    /* TODO verify that it really don't needed
     * it might not work if launched right in boot sequence
     * while PMU isn't properly initialized by
     * vendor's code
     */

    REG32(PMU_CTL) |= BIT(10);
    REG32(CMU_HDMIPLL) = (REG32(CMU_HDMIPLL) & 0xfffffff0) | 0x9;
    delay(0x1000);
    uint32_t saved_busclk = REG32(CMU_BUSCLK);
    REG32(CMU_BUSCLK) = (saved_busclk & 0xfffffffc) | 0x3;
    delay(0x100);

    REG32(PMU_CTL1) &= ~BIT(11);
    REG32(PMU_CTL2) = (REG32(PMU_CTL2) & 0xffff0000) | 0x6dd5;
    REG32(PMU_CTL2) = (REG32(PMU_CTL2) & 0xfff00f0f) | 0xf90f0;
    REG32(PMU_CTL1) |= BIT(23);
    delay(0x10000);
    REG32(PMU_CTL2) = (REG32(PMU_CTL2) & 0xffff0000) | 0x9dd5;
    REG32(PMU_CTL1) |= BIT(11);
    delay(0x1000);
    REG32(PMU_CTL1) |= BIT(22);
    delay(0x18000);

    REG32(CMU_DEVCLKEN) |= BIT(18);
    REG32(ADC_DEBUG) &= 0xffffffc7;
    REG32(ADC_CTL) = (REG32(ADC_CTL) & 0xfffcffff) | 0x80;

    REG32(PAD_DRV2) = 0x57; /* controversial */
#endif

    REG32(CMU_DEVCLKEN) |= BIT(6) | BIT(5);
    delay(10);
    REG32(CMU_DDRPLL) = ddr_pll[idx] | BIT(12);
    delay(0x38000);
    REG32(CMU_DEVRST) &= ~BIT(0);
    delay(10);
    REG32(CMU_DEVRST) |= BIT(0);
    delay(10);

#if 0 /* part of init sequence incl. PMU */
    REG32(PMU_CTL) &= ~BIT(10);
#endif

    REG32(DDR_DQS_DLY) = 0x1818;
    REG32(DDR_CLK_CFG) = 0x121208;
    REG32(DDR_EN) = 0x12800320 | 0x800000;
    REG32(DDR_CTL) = ddr_maybe_ctl[idx];
    REG32(DDR_CMD) = ddr_maybe_cmd[idx];
    REG32(DDR_REG_1C) = 0x40000033;
    REG32(DDR_REG_10) = 0x840;
    REG32(DDR_REG_0C) = 0x1000;
    while (REG32(DDR_REG_0C) == 0x1000)
      ;

    /* 168MHz related settings */
    REG32(DDR_CLK_CFG) = 0x00101008;
    REG32(DDR_DQS_DLY) = 0x00001D1D;

#if 0
    REG32(CMU_BUSCLK) = saved_busclk;
    delay(0x1000);
    REG32(CMU_HDMIPLL) &= 0xfffffff0;
#endif
    dram_determine_capacity();
}

#endif

uint32_t dram_get_capacity(void)
{
    return capacity;
}
