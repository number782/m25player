/**
 * ATJ2273 findings:
 * LCD unit is same as ATJ2259C, except a few minor differences:
 * - No FIFO register, thus no way to use DMA directly with LCD controller.
 * - FWCS CC_ODD/EVEN absent
 * - for driving panel with all 0s or all 1s DE have to be configured and started.
 * TODO: color formats
 *
 * DE unit have 4 planes, first three are background ones whereas 4-th is overlay.
 * There is priority for background planes detected P0 and P1 are equal, P2 lowest.
 * Also there's dependency which plane should appear first:
 * - if P2 placed in the middle, the bottom plane won't show as well as P2.
 * Background planes width are equal to the whole screen size (sadly).
 * Only controlled thing for them is vertical position and on/off.
 */

#include <stdint.h>
#include <stddef.h>

#include "timer.h"
#include "pmu.h"
#include "cmu.h"
#include "uart.h"
#include "dram.h"
#include "brom.h"

#if SOC_VERSION == ATJ2259C

#define DMA_CHAN_USE 2

static void wait_for_dmadone(int chan)
{
    while ((REG32(DMA_IRQPD) & BIT(chan * 2)) == 0)
        ;
    REG32(DMA_IRQPD) = BIT(chan * 2);
}

#endif

#if 0 // 2273C specific
static void DE_reset(void)
{
    REG32(DE_ENABLE) = 0;
    REG32(CMU_DEVRST) &= ~(BIT(31) | BIT(12));
    delay(10);
    REG32(CMU_DEVRST) |= BIT(31) | BIT(12);
    delay_us(5);

    //DE_set_transform_coeffs(0x10,0);
    REG32(DE_OVL_SCOEF0) = 0x4000;
    REG32(DE_OVL_SCOEF1) = 0xff093efa;
    REG32(DE_OVL_SCOEF2) = 0xfd1339f7;
    REG32(DE_OVL_SCOEF3) = 0xfa1e31f7;
    REG32(DE_OVL_SCOEF4) = 0xf82828f8;
    REG32(DE_OVL_SCOEF5) = 0xf7311efa;
    REG32(DE_OVL_SCOEF6) = 0xf73913fd;
    REG32(DE_OVL_SCOEF7) = 0xfa3e09ff;

    REG32(DE_STAT) = 0xffffff;
    REG32(DE_REG_11C) = 0x12;

    REG32(DE_REG_2C)    = 0x200080;
    REG32(DE_OVL_ISIZE) = 0x200080;
    REG32(DE_OVL_OSIZE) = 0x200080;
    REG32(DE_OVL_SR)    = 0x20002000;
    REG32(DE_REG_3C)    = 0x800000;

    REG32(DE_REG_120) &= 0xffffff9f;
    REG32(DE_REG_120) |= 0x00000020;
}

static void DE_set_size(uint32_t width, uint32_t height)
{
    REG32(DE_IF_CON) &= 0xffffffe0;
    REG32(DE_IF_CON) |= 0x185;//0x101;0x105;0x181;0x185;
    //DE_IF_CON |= 0x83;0x87;
    //DE_IF_CON |= 0x00;0x02;0x22;0x42;
#if 0
    DE_IF_CON &= 0xfffffee0;
    DE_IF_CON |= 0x81;0x85;
#endif
    REG32(DE_SIZE) = (height << 16) | width;
}

static void FUN_c020155c(uint32_t height)
{
    //REG32(DE_REG_120) |= BIT(3);
    //REG32(DE_REG_128) = (height << 16) | 800;
}

static void DE_reconfigure(uint32_t width, uint32_t height)
{
    REG32(DE_ENABLE) = (REG32(DE_ENABLE) & ~0x30) | 0x01;
#if 0
    REG32(DE_LCD_CTL) = REG32(DE_LCD_CTL) & 0xfffffff0 | 9;
#endif
    REG32(DE_LCD_CTL) = (REG32(DE_LCD_CTL) & 0xfffffe1f) | 0x98;

    REG32(DE_REG_3C) = (height << 16) | width;
    REG32(DE_REG_2C) = (height << 16) | width;
    REG32(DE_OVL_ISIZE) = (height << 16) | width;

    REG32(DE_OVL_OSIZE) = (height << 16) | width;
    REG32(DE_OVL_SR) = 0x20002000; // 1.0 x 1.0

    REG32(DE_REG_4C) = 0x201ff;
    REG32(DE_REG_7C) = width / 2;
#if 0
    REG32(DE_LCD_CTL) &= BIT(12);
#else
    REG32(DE_LCD_CTL) |= BIT(12);
#endif
}

static void DE_reconfigure2(uint32_t width, uint32_t height)
{
    REG32(DE_REG_30) = (height << 16) | width;
    REG32(DE_REG_20) = (0 << 16) | 0;
    REG32(DE_LCD_CTL) &= ~BIT(12);
    REG32(DE_REG_40) |= BIT(18);
    //REG32(DE_REG_40) |= BIT(19); // when zoom_in_2x+

    REG32(DE_REG_70) = 1;
    REG32(DE_LCD_CTL) = 1;//(REG32(DE_LCD_CTL) & 0xfffffff0) | 9;
}

static void DE_set_ovl_fmt(void)
{
    // see de_owl_color_mode_to_hw_mode
#define OVL_FORMAT_RGB565   (0)
#define OVL_FORMAT_ARGB8888 (1)
#define OVL_FORMAT_NV12     (2)
#define OVL_FORMAT_NV21     (3)
#define OVL_FORMAT_ARGB1555 (4)
#define OVL_FORMAT_ABGR8888 (5)

    const int format = OVL_FORMAT_ABGR8888;
    REG32(DE_OVL_CFG) = (REG32(DE_OVL_CFG) & 0xfffffff8) | format;
}

void LCDPLL_setup(uint32_t clk_khz, int enable)
{
    uint32_t val = REG32(CMU_LCDPLL);

    val &=  0xfffff6bc;
    if (clk_khz == 108000) {
        val |= 1;
    } else if (clk_khz == 50400) {
        val |= 0;
    } else {
        val |= 2;
    }

    if (enable == 0)
        val |= BIT(2);
    else
        val |= BIT(2) | BIT(8);
    REG32(CMU_LCDPLL) = val;
}

static void set_de_clock_divisor(uint32_t div)

{
  uint32_t val = REG32(CMU_DECLK);
  REG32(CMU_DECLK) = (val & 0xffffffc0) | (div - (div != 0));
  return;
}

#endif

uint16_t * const DRAM_start   = (uint16_t *)(uintptr_t)0xa0000000;
uint16_t * const framebuffer1 = DRAM_start;
uint16_t * const framebuffer2 = DRAM_start + 0x80000;
uint16_t * const framebuffer3 = DRAM_start + 0x100000;
uint16_t * const framebuffer4 = DRAM_start + 0x180000;

static void draw_image(int w, int h)
{
    const uint16_t color0 = 0x0000;
    const uint16_t color1 = 0xffff;
    const uint16_t color2 = 0xf800;
    const uint16_t color3 = 0x001f;

    // fill the screen by 8x8 pixels chess-board like pattern
    uint16_t *fb = framebuffer1;
    for (int y = 0; y < h; y++) {
        for (int x = 0; x < w; x++) {
            if ((y ^ x) & 8) {
                *fb++ = color1;
            } else {
                *fb++ = color0;
            }
        }
    }

    fb = framebuffer2;
    for (int y = 0; y < h; y++) {
        for (int x = 0; x < w; x++) {
            if ((y ^ x) & 8) {
                *fb++ = color2;
            } else {
                *fb++ = color2;
            }
        }
    }
#if SOC_VERSION == ATJ2273C
    // draw one diagonal line
    for (int i = 0; i < h * w; i++) {
        framebuffer3[i] = color0;
    }
    for (int i = 0; i < h; i++) {
        framebuffer3[i+w*i] = color1;
    }

    // draw one diagonal line for overlay
    // which is half in size (400x240)
    for (int i = 0; i < h * w; i++) {
        framebuffer4[i] = color1;
    }
    for (int i = 0; i < h; i++) {
        framebuffer4[i+w*i] = color3;
    }
#endif
}

static void wait_for_vblank(int skip_frames)
{
    while (skip_frames-- >= 0) {
        REG32(LCD_STATUS) = 0xf0000000; // pending bits work even without enabling
        while ((REG32(LCD_STATUS) & BIT(31)) == 0)
            ;
    }
}

#if SOC_VERSION == ATJ2273C

static void DE_init(uint32_t width, uint32_t height)
{
    REG32(CMU_LCDPLL) = 4;
    delay_us(5000);
    REG32(CMU_DECLK) = 0;

    REG32(DE_ENABLE) = 0;
    REG32(CMU_DEVRST) &= ~(BIT(31) | BIT(12));
    delay(10);
    REG32(CMU_DEVRST) |= BIT(31) | BIT(12);
    delay_us(5);

    REG32(DE_IF_CON) = 0x005;
    REG32(DE_SIZE) = (height << 16) | width;

    REG32(DE_ENABLE) = 0;

#if 0
    REG32(DE_PLANE0_SIZE) = (240 << 16) | width;
    REG32(DE_PLANE0_POS) = (0 << 16) | 0;
    REG32(DE_PLANE0_CFG) = (12 << 16) | 0;
    REG32(DE_PLANE0_STRD) = width / 2;

    REG32(DE_PLANE1_SIZE) = (240 << 16) | width;
    REG32(DE_PLANE1_POS) = (240 << 16) | 0;
    REG32(DE_PLANE1_CFG) = (12 << 16) | 0;
    REG32(DE_PLANE1_STRD) = width / 2;

    REG32(DE_PLANE2_SIZE) = (320 << 16) | width;
    REG32(DE_PLANE2_POS) = (160 << 16) | 0;
    REG32(DE_PLANE2_CFG) = (12 << 16) | 0;
    REG32(DE_PLANE2_STRD) = width / 2;
    REG32(DE_LCD_CTL) = 0x7;
#else
    REG32(DE_PLANE0_SIZE) = (height << 16) | width;
    REG32(DE_PLANE0_POS) = (0 << 16) | 0;
    REG32(DE_PLANE0_CFG) = (12 << 16) | 0;
    REG32(DE_PLANE0_STRD) = width / 2;

    REG32(DE_LCD_CTL) = 0x1;
#endif

    REG32(DE_REG_80) = 0;
    REG32(DE_REG_84) = 0;
    REG32(DE_REG_88) = 0x15;
    REG32(DE_STAT) = 0xffffff;

#if 0
    /* playing around overlay */
    REG32(DE_OVL_SCOEF0) = 0x4000;
    REG32(DE_OVL_SCOEF1) = 0xff093efa;
    REG32(DE_OVL_SCOEF2) = 0xfd1339f7;
    REG32(DE_OVL_SCOEF3) = 0xfa1e31f7;
    REG32(DE_OVL_SCOEF4) = 0xf82828f8;
    REG32(DE_OVL_SCOEF5) = 0xf7311efa;
    REG32(DE_OVL_SCOEF6) = 0xf73913fd;
    REG32(DE_OVL_SCOEF7) = 0xfa3e09ff;

    REG32(DE_OVL_CFG) = 0;
    REG32(DE_OVL_ISIZE) = ((height / 1) << 16) | (width / 1);
    REG32(DE_OVL_OSIZE) = ((height / 1) << 16) | (width / 1);
    REG32(DE_OVL_SR)    = 0x20002000; // scaling ratio: 1.0 x 1.0

    REG32(DE_OVL_SIZE) = width / 1;
    REG32(DE_OVLP_CFG) = 0x10100;
    REG32(DE_OVL_POS) = 0;//((height / 4) << 16) | (width / 4);
    REG32(DE_OVL_STRD) = width / 1 / 2;

    REG32(DE_REG_11C) = 0x12;
    REG32(DE_REG_120) &= 0xffffff9f;
    //REG32(DE_REG_120) |= 0x00000020;
    REG32(DE_REG_128) = height << 16;

    REG32(DE_LCD_CTL) = BIT(12) | 0x38 | 0x7;
#endif
}

static void DE_set_fb_plane(void *plane1, void *plane2, void *plane3, void *plane4)
{
    REG32(DE_PLANE0_BA) = (uint32_t)plane1;
    REG32(DE_PLANE1_BA) = (uint32_t)plane4;// + (480 - 1) * 800 * 2;
    REG32(DE_PLANE2_BA) = (uint32_t)plane3;
    REG32(DE_OVL_BA0)   = (uint32_t)plane4;
}

static void DE_start(void)
{
  REG32(DE_ENABLE) = /*0x31*/0xff;
}

#endif

extern void target_flush_caches(void);

const cmu_config_t cmu_config_400 = {
    .core_pll_freq_hz   =  450 * 1000 * 1000U,
    .cpu_freq_hz        =  450 * 1000 * 1000U,
    .system_freq_hz     =  150 * 1000 * 1000U,
    .peripheral_freq_hz =   45 * 1000 * 1000U,
};

int main(void)
{
    PMU_init(&pmu_default_config);
    CMU_init(&cmu_default_config);
    CMU_gate_unneeded();
    UART1_setup(115200);

    UART1_puts("PMU,CMU,UART OK, if you see that\r\n");


#if SOC_VERSION == ATJ2259C
    dram_init(96);
#elif SOC_VERSION == ATJ2273C
    dram_init(180); // 156 default, 204 seems max stable, 216(last preset) not works
#else
#error "Not supported"
#endif
    target_flush_caches();

#if SOC_VERSION == ATJ2259C
    uint32_t cpuclk = CMU_get_core_pll_frequency();
    uint32_t div = cpuclk / 9000000;
    //uint32_t effective_clock = cpuclk / div;
    uint32_t prediv = div / 16 + 1;
    if (prediv > 4)
        prediv = 4;
    div /= prediv;
    if (div > 16)
        div = 16;
    if (div > 0)
        div -= 1;
    if (prediv > 0)
        prediv -= 1;
    REG32(CMU_LCDCLK) = BIT(6) | (prediv << 4) | (div << 0);
    REG32(CMU_DEVCLKEN) |= /*BIT(28) |*/ BIT(3);
    delay(10000);
    REG32(CMU_DEVRST) &= ~BIT(28);
    delay(5);
    REG32(CMU_DEVRST) |= BIT(28);

    REG32(GPIO_MFCTL1) = (REG32(GPIO_MFCTL1) & ~BIT(13)) | BIT(31); // switch LCD control pins to LCD (which?)
    REG32(GPIO_MFCTL2) = (REG32(GPIO_MFCTL2) & 0xffff4000) | 0xa524; // completely opaque bits
    REG32(LCD_STATUS) = 0xf0000000; // clear pending irqs and disable all new irqs
    REG32(LCD_SIZE) = (REG32(LCD_SIZE) & 0xfc00fc00) | 0x010f01df; // 480x272
    REG32(LCD_TIMING0) &= 0xffffff0f;
    REG32(LCD_TIMING1)  = 0x0010202b;
    REG32(LCD_TIMING2)  = 0x00a0100c;
    REG32(LCD_PWM) = 0xfdf; // PWM1_DUTY = 0x3f; 100% PWM1_DUTY = 0x1f; 50%
    REG32(LCD_COLOR) = 0x000000;
    //REG32(LCD_CTRL0) = (REG32(LCD_CTRL0) & 0x7ff8ff22) | 0x00010084; // FWCS = keep, I/F = 0b001 18-bit parallel, CC_ODD=keep, CC_EVEN=keep,PAD=keep,VOM=0b10 video px data, DF=0b001 16-BPP (R:5/G:6/B:5), PS=keep, EN=0
    //REG32(LCD_CTRL0) = (REG32(LCD_CTRL0) & 0x7ff80322) | 0x000100c4; // drive the panel with default color, EN=0
    REG32(GPIO_BDAT) &= ~BIT(31);
    REG32(GPIO_BOUTEN) |= BIT(31);
    REG32(GPIO_BDAT) |= BIT(31);

    // DMA setup
    REG32(CMU_DEVCLKEN) |= BIT(8);
    if (DMA_CHAN_USE >= 4)
        REG32(CMU_DMACLK) |= BIT(DMA_CHAN_USE) >> 4;
    delay(100);
    REG32(DMA_CTL) = 0x00000000; // it works without opaque 0x202 bits as well, kept for reference if something go wrong in linux
    REG32(DMA_IRQEN) &= ~(BIT(DMA_CHAN_USE*2) | BIT (DMA_CHAN_USE*2+1));
    REG32(DMA_IRQPD) = BIT(DMA_CHAN_USE*2) | BIT (DMA_CHAN_USE*2+1);
    REG32(DMACH_MODE(DMA_CHAN_USE)) = (0b101 << 29) // DBURLEN=single
                                    | (0b0   << 28) // RELO=oneshot
                                    | (0b0   << 27) // DDSP=0
                                    | (0b0   << 26) // DCOL=0
                                    | (0b0   << 25) // DDIR=0
                                    | (0b1   << 24) // DFXA=1
                                    | (27    << 19) // DTRG=27(reversed as LCD)
                                    | (0b10  << 17) // DTRANWID=32 // changes nothing
                                    | (0b1   << 16) // DFXS=1
                                    | (0b101 << 13) // SBURLEN=incr8 r1->single r2->incr4 r4->incr8 r6,r7->no stable pattern
                                    | (0b0   << 12) // reserved bit
                                    | (0b0   << 11) // SDSP=0
                                    | (0b0   << 10) // SCOL=0
                                    | (0b0   <<  9) // SDIR=0
                                    | (0b0   <<  8) // SFXA=0
                                    | (16    <<  3) // STRG=16(SDRAM)
                                    | (0b10  <<  1) // STRANWID=32
                                    | (0b1   <<  0) // SFXS=1
    ;

    REG32(DMACH_SRC(DMA_CHAN_USE)) = 0xA0000000 & 0x1fffffff;    // source set to beginning of SDRAM physical address
    REG32(DMACH_DST(DMA_CHAN_USE)) = (LCD_FIFODAT) & 0x1fffffff; // destination set to LCD FIFO register physical address
    REG32(DMACH_CNT(DMA_CHAN_USE)) = 480*272*2;                  // framebuffer size 480*272*2 bytes
    REG32(DMACH_CMD(DMA_CHAN_USE)) = 0;

    draw_image(480, 272);

    //REG32(SDR_CTL) = (REG32(SDR_CTL) & 0xffff8fff) | 0x5000; // increase DMA4-7 priority to access DRAM, (value 0x5 looks odd).

    REG32(LCD_CTRL0) = ((DMA_CHAN_USE < 4) << 19) // FWCS=0 for DMA4..7, 1 for DMA0..3
                     | (0b001 << 16)              // I/F 18-bit parallel
                     | (0b000 << 13)              // CC_ODD=RGB
                     | (0b000 << 10)              // CC_EVEN=RGB
                     | (0b00  <<  8)              // PAD=no
                     | (0b10  <<  6)              // VOM=real data from FIFO
                     | (0b0   <<  5)              // reserved
                     | (0b001 <<  2)              // DF=RGB565
                     | (0b0   <<  1)              // PS=normal sequence
                     | (0b0   <<  0)              // EN=0 (don't enable or disable LCD)
    ;

    REG32(DMACH_CMD(DMA_CHAN_USE)) = 1u;
    REG32(LCD_CTRL0) |= BIT(0); // EN=1

    // for smooth experience:
    // panel needs to consume some frames to get in sync and start display picture well
    wait_for_vblank(5);

    // enable clock, enable pwm at max duty
    REG32(CMU_FMCLK) = (REG32(CMU_FMCLK) & 0xffffffc3) | BIT(5); // PWM freq 32768 hz /32
    REG32(PMU_CHG) = (REG32(PMU_CHG) & 0xffff00ff) | BIT(15) | (0x00 << 8); // lowest number is highest light
    // with BIT(14) set aka PPHS (phase select) we can get backlight shutdown state (with 0 value) and has direct dependency bw number and luminosity
    // with BIT(14) cleared we can get maximal luminosity at number 0 (which can't be acheved without BIT(14) and has reverse dependency

#if 0
    for(;;) {
        wait_for_vblank(180);
        //REG32(GPIO_MFCTL1) |= BIT(13); // switch bw CPU/RGB iface? which pins? (definitely LCD i guess it's a pixel clock)
        //REG32(GPIO_MFCTL2) = (REG32(GPIO_MFCTL2) & 0xffff4000) | 0xa520; // bit 2 makes picture a bit yellow (blue pin(s) affected) LDRD5 & LDRD4 & LDRD3  / B5 B4 B3
        //REG32(GPIO_MFCTL2) = (REG32(GPIO_MFCTL2) & 0xffff4000) | 0xa504; // bit 5 makes picture much more yellow (blue pin(s) affected)  LDRD6 & LDRD7 / B6 B7
        //REG32(GPIO_MFCTL2) = (REG32(GPIO_MFCTL2) & 0xffff4000) | 0xa564; // bit 6 makes picture a bit ... cold? (green pin(s) affected) G4
        //REG32(GPIO_MFCTL2) = (REG32(GPIO_MFCTL2) & 0xffff4000) | 0xa424; // bit 8 purple (green pin(s) affected) G3 G2 G6 G7
        //REG32(GPIO_MFCTL2) = (REG32(GPIO_MFCTL2) & 0xffff4000) | 0xa724; // bit 9 makes picture yellow (blue pin(s) affected) LDRD6 & LDRD7
        //REG32(GPIO_MFCTL2) = (REG32(GPIO_MFCTL2) & 0xffff4000) | 0xa124; // bit 10 a bit purple (green pin(s) affected) G5 G4
        //REG32(GPIO_MFCTL2) = (REG32(GPIO_MFCTL2) & 0xffff4000) | 0x8524; // bit 13 cyan (red pin(s) affected) all Rx
        //REG32(GPIO_MFCTL2) = (REG32(GPIO_MFCTL2) & 0xffff4000) | 0x2524; // bit 15 white screen - guess it manages control signals (DE at least)
        wait_for_vblank(180);
        REG32(GPIO_MFCTL2) = (REG32(GPIO_MFCTL2) & 0xffff4000) | 0xa524; // flipping bits 0,1,3,4,7,11,12 does not affect picture, they can manage some unused in rzx46 pins like B2 R2 etc
    }
#endif
    REG32(DMA_IRQEN) |= BIT(DMA_CHAN_USE * 2);
    for(int j = 0; j < 10; j++) {
        for (int i = 0; i < 60; i++) {
            wait_for_dmadone(DMA_CHAN_USE);
            REG32(DMACH_SRC(DMA_CHAN_USE))  = (uintptr_t)framebuffer2 & 0x1fffffff;
            REG32(DMACH_CMD(DMA_CHAN_USE)) = 1u;
        }
        for (int i = 0; i < 60; i++) {
            wait_for_dmadone(DMA_CHAN_USE);
            REG32(DMACH_SRC(DMA_CHAN_USE))  = (uintptr_t)framebuffer1 & 0x1fffffff;
            REG32(DMACH_CMD(DMA_CHAN_USE)) = 1u;
        }
        if (j == 5) {
            REG32(CMU_DEVRST) &= ~BIT(28);
            break;
        }
    }

#elif SOC_VERSION == ATJ2273C

    /* Set backlight to maximum brightness */
    const int backlight_level_pct = 100;
    REG32(CMU_DEVCLKEN) |= BIT(26);
    REG32(MFP_CTL1) |= BIT(31) | BIT(21);
    REG32(GPIO_AINEN)  &= ~BIT(1);
    REG32(GPIO_AOUTEN) &= ~BIT(1);

    REG32(CMU_PWM1CLK) = 0x1010;

    if (backlight_level_pct <= 0) {
        REG32(PWM1_CTL) = 0;
        REG32(CMU_DEVCLKEN1) &= ~BIT(9);
    } else {
        uint32_t value = backlight_level_pct * 64 / 100;
        if (value < 2)
            value = 1;
        else
            value--;
        if (value > 63)
            value = 63;
        REG32(CMU_DEVCLKEN1) |= BIT(9);
        REG32(PWM1_CTL) = 0x100 | (value & 0x3f);
    }

    /* LCD Pixel clock setup */
#if 1
    REG32(CMU_NANDCLK) = 0x001;
    REG32(CMU_NANDPLL) = 0x10c;
    REG32(CMU_LCDCLK)  = 0x0; // for 60Hz, divisor 2: 72/2=36MHz
    int fps = 60;
#else
    REG32(CMU_NANDCLK) = 0x001;
    REG32(CMU_NANDPLL) = 0x10a;
    REG32(CMU_LCDCLK)  = 0x0; // for 50Hz, divisor 2: 60/2=30MHz
    int fps = 50;
#endif

    /* set pins to LCD function, increase drive strength */
    // LCD_D0..D3 mux (SD0DL = 0b11)
    // LCD_D4..D7 have no multifunc
    // LCD_D8..D11 (LCDDHL = 0b0, LCDBT = 0b0)
    // LCD_D12..D15 (LCDDHL = 0b0, BTLCD = 0b1, LCDBT = 0b0)
    // LCD_LDE (LCDDHL = 0b0, LCDBT = 0b0)
    // LCD_HSYNC, LCD_VSYNC, LCD_DCLK (LCDDHL = 0b0)
    REG32(MFP_CTL1) = (REG32(MFP_CTL1) & ~BIT(20)) | BIT(31); // LCDBT = 0b0
    REG32(MFP_CTL0) = (REG32(MFP_CTL0) & ~BIT(31)) | (3 << 22) | BIT(19);
    REG32(PAD_DRV1) |= 0x03c00000;

    /* LCD controller setup */
    REG32(CMU_DEVCLKEN) |= BIT(3);
    delay(1000);

    REG32(CMU_DEVRST) &= ~BIT(28);
    delay(5);
    REG32(CMU_DEVRST) |= BIT(28);
    delay(5);

    /* LCD configure for 800x480 */
    const int width = 800;
    const int height = 480;
    REG32(LCD_SIZE)    = ((height - 1) << 16) | (width - 1);
    REG32(LCD_TIMING0) = REG32(LCD_TIMING0) & 0xffffff0f; // normal polarity for all 4 signals
    REG32(LCD_TIMING1) = 0x06313c6f; // horizontal timings (panel specific) width=100, front=80, back=112
    REG32(LCD_TIMING2) = 0x01302427; // vertical timings (panel specific) width=20, front=10, back=40
    REG32(LCD_COLOR)   = 0xff;
    REG32(LCD_CTRL0) = (0b010 << 16)              // I/F 16-bit parallel RGB565
                     | (0b000 << 13)              // CC_ODD=RGB - seems not working
                     | (0b000 << 10)              // CC_EVEN=RGB - seems not working
                     | (0b00  <<  8)              // PAD=no
                     | (0b10  <<  6)              // VOM=from DE
                     | (0b0   <<  5)              // reserved
                     | (0b001 <<  2)              // DF=RGB565
                     | (0b0   <<  1)              // PS=normal sequence
                     | (0b0   <<  0)              // EN=0 (don't enable LCD)
    ;

    /* DE controller setup */

    draw_image(800, 480);

    REG32(CMU_DEVCLKEN) |= BIT(2) | BIT(12);

    DE_init(800, 480);
    DE_set_fb_plane(framebuffer1, framebuffer2, framebuffer3, framebuffer4);
    DE_start();
    REG32(LCD_CTRL0) |= BIT(0);

#if 0
    wait_for_vblank(5);

    for(int i = 0; i < 200; i++) {
        wait_for_vblank(1);
        //REG32(DE_PLANE1_POS) = (200-i) << 16;
        REG32(DE_PLANE1_POS) = (REG32(DE_PLANE1_POS) & 0xffff0000) | i;
        REG32(DE_PLANE1_SIZE) = (REG32(DE_PLANE1_SIZE) & 0xffff0000) | (800-i);
        //REG32(DE_PLANE1_STRD) = (800-i) / 2;
    }
    wait_for_vblank(1);
    REG32(DE_PLANE1_POS) = (REG32(DE_PLANE1_POS) & 0xffff0000) | 0;
    REG32(DE_PLANE1_SIZE) = (REG32(DE_PLANE1_SIZE) & 0xffff0000) | 800;
    //REG32(DE_PLANE1_STRD) = 800 / 2;
#endif

#endif

    UART1_puts("Going back to ADFU\r\n");
    /* let's take some time finishing UART transfer */
    delay(20000);

    BROM_enter_ADFU();
    return 0;
}
