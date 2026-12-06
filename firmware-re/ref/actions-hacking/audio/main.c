#include <stdbool.h>

#include "pmu.h"
#include "cmu.h"
#include "uart.h"
#include "timer.h"
#include "brom.h"

#define PLAYBACK_VOLUME_PCT (10)

#define SAMPLERATE_96K      (0)
#define SAMPLERATE_88K      (8|0)
#define SAMPLERATE_48K      (1)
#define SAMPLERATE_44K      (8|1)
#define SAMPLERATE_32K      (2)
#define SAMPLERATE_24K      (3)
#define SAMPLERATE_22K      (8|3)
#define SAMPLERATE_16K      (4)
#define SAMPLERATE_12K      (5)
#define SAMPLERATE_11K      (8|5)
#define SAMPLERATE_8K       (6)

#define USE_SAMPLERATE      SAMPLERATE_48K

#define USE_MONO            (true)
#define USE_S24LE           (true)

/* All cyclic */
// #define IRAM_DMA_MODE225X   (0x1134a004 | (17 << 3))
// #define DRAM_DMA_MODE225X   (0x1134a004 | (16 << 3))
#define IRAM_DMA_MODE225X   (0x1133a08d)
#define DRAM_DMA_MODE225X   (0x1133a085)
#define IRAM_DMA_MODE227X   (0x83430304)
#define DRAM_DMA_MODE227X   (0x83430312)

#if SOC_VERSION == ATJ2273C
#define AMP_EN_GPIO_PORT 1   // GPIOB20
#define AMP_EN_GPIO_PIN  20
uint8_t * const IRAM2_start = (uint8_t *)(uintptr_t)0xb4080000;
#define IO_BUFFER IRAM2_start
#define DMA_CHANNEL         (1)
#endif

#if SOC_VERSION == ATJ2273S
#define AMP_EN_GPIO_PORT 1   // GPIOB20
#define AMP_EN_GPIO_PIN  20
static uint32_t buffer[4096/4];
#define IO_BUFFER ((uint8_t *)buffer)
#define DMA_CHANNEL         (1)
#endif

#if SOC_VERSION == ATJ2259C
#define AMP_EN_GPIO_PORT 0   // GPIOA26
#define AMP_EN_GPIO_PIN  26

#define DAC_FIFO_IN_SEL_APB (0b00) // expected
#define DAC_FIFO_IN_SEL_ADC (0b11)

#define DAC_FIFO_EMCO_16    (0b00) // looks useless (all slots empty)
#define DAC_FIFO_EMCO_15    (0b01) // usable for mono (15 out of 16 slots are empty)
#define DAC_FIFO_EMCO_14    (0b10) // best for stereo, default
#define DAC_FIFO_EMCO_13    (0b11) // no good usage

#define FIFO_IN_SEL          DAC_FIFO_IN_SEL_APB
#define FIFO_EMCO            DAC_FIFO_EMCO_14

static uint32_t buffer[4096/4];
#define IO_BUFFER ((uint8_t *)buffer)
#define DMA_CHANNEL         (0)
#endif

static const int16_t sine_wave_1k_at_48khz[48] = {
    0,
    4277,
    8481,
    12540,
    16384,
    19948,
    23170,
    25997,
    28378,
    30274,
    31651,
    32488,
    32768,
    32488,
    31651,
    30274,
    28378,
    25997,
    23170,
    19948,
    16384,
    12540,
    8481,
    4277,
    0,
    -4277,
    -8481,
    -12540,
    -16384,
    -19948,
    -23170,
    -25997,
    -28378,
    -30274,
    -31651,
    -32488,
    -32768,
    -32488,
    -31651,
    -30274,
    -28378,
    -25997,
    -23170,
    -19948,
    -16384,
    -12540,
    -8481,
    -4277,
};

static void dump_regs(const char* header)
{
    UART1_puts(header);
    UART1_puts("\r\n");

    uint32_t p = DAC_BASE;
    while (p <= DAC_BASE + 0x20) {
        UART1_put_hex32(p);
        UART1_puts(":");
        UART1_put_hex32(REG32(p));
        UART1_puts("\r\n");
        p += 4;
    }
}

static int v_volume = 0;

static void dac_play(void)
{
#if USE_S24LE
    // prepare sine wave in IO_BUFFER
    for (int i = 0; i < 960 * 2 * 2 / 3; i += 3) {
        int32_t val = (int32_t)sine_wave_1k_at_48khz[i % 48] * 256;

        IO_BUFFER[i]   = val & 0xff;
        IO_BUFFER[i+1] = (val >> 8) & 0xff;
        IO_BUFFER[i+2] = (val >> 16) & 0xff;
    }
#else
#if 1 // STEREO S32LE
    int16_t *samples_buf = (int16_t*)IO_BUFFER;
    for (int i = 0; i < 960 * 2; i+=2) {
        samples_buf[i]   = 0;//sine_wave_1k_at_48khz[(i+0) % 48];
        samples_buf[i+1] = sine_wave_1k_at_48khz[(i+1) % 48];
    }
#else
    // prepare sine wave in IO_BUFFER
    int16_t *samples_buf = (int16_t*)IO_BUFFER;
    for (int i = 0; i < 960 * 2; i++) {
        samples_buf[i] = sine_wave_1k_at_48khz[i % 48];
    }
#endif
#endif

#if SOC_VERSION == ATJ2259C

    // set sample rate (and enable PLL)
    REG32(CMU_DEVCLKEN) |= BIT(8) | BIT(17) | BIT(18);
    REG32(CMU_AUDIOPLL) = USE_SAMPLERATE | BIT(4);
    delay(400);
    REG32(CMU_DMACLK) = 0x0f;

    // setup DAC

    // reset to defaults
    REG32(DAC_CTL) = 0x030098b0;
    REG32(DAC_ANALOG) = 0x2155a000;

    // set/clear mono
    REG32(DAC_CTL) = (REG32(DAC_CTL) & ~BIT(10)) | (USE_MONO ? BIT(10) : 0);
    // set volume level
    uint32_t vol = 32 * PLAYBACK_VOLUME_PCT / 100;
    if (vol >= 32)
        vol = 31;

    REG32(DAC_ANALOG) = (REG32(DAC_ANALOG) & 0xffffff07) | (vol << 3);
    REG32(DAC_ANALOG2) = (REG32(DAC_ANALOG2) & 0xffffff9f) | 0x128;

    // FIFO setup
    REG32(DAC_FIFOCTL) &= ~BIT(0); // reset FIFO
    REG32(DAC_FIFOCTL) = (REG32(DAC_FIFOCTL) & 0xfffffff9) | (FIFO_IN_SEL << 1);
    REG32(DAC_FIFOCTL) = (REG32(DAC_FIFOCTL) & 0xffffff9f) | (FIFO_EMCO << 5);
    REG32(DAC_FIFOCTL) &= ~BIT(4); // disable DSP mode
    REG32(DAC_FIFOCTL) |= BIT(8);  // DRQ enable on EMCO
    REG32(DAC_FIFOCTL) &= ~BIT(9); // IRQ disable on EMCO

    // does almost the same as FIFO code above
    //REG32(DAC_FIFOCTL) = (REG32(DAC_FIFOCTL) & 0xffffff8f) | 0x141;

    // Enable everything
    REG32(DAC_FIFOCTL) |= BIT(0);
    REG32(DAC_ANALOG) |= 0x0806;  // mute bits work as per DS, not as per ada.drv
    REG32(DAC_ANALOG) |= 1;  // mute bits work as per DS, not as per ada.drv
    REG32(DAC_CTL) |= BIT(0);
#endif

#if SOC_VERSION == ATJ2273S
    const int ic_type = 0x09; // BROM_get_chip_revision().major;
    const int obscure_variable1 = 0;
    REG32(CMU_DEVCLKEN) |= BIT(17) | BIT(18) | BIT(8); // DAC & ADC & DMA
    delay(400);
    REG32(CMU_DEVRST) &= ~(BIT(21) | BIT(22));
    delay(100);
    REG32(CMU_DEVRST) |= BIT(21) | BIT(22);
    delay(400);
    REG32(CMU_AUDIOPLL) = USE_SAMPLERATE | BIT(4);
    delay(400);

    dump_regs("Default reset");

    if (obscure_variable1 == 0)
        REG32(DAC_ANALOG2) |= 0x2000;
    REG32(DAC_ANALOG2) |= 0x400;
    REG32(DAC_ANALOG2) |= 0x800;
    REG32(DAC_ANALOG2) |= 0x200;
    REG32(DAC_ANALOG2) = (REG32(DAC_ANALOG2) & 0xffff3fff) | 0x4000;
    REG32(DAC_ANALOG) = (REG32(DAC_ANALOG) & 0xffff8fff) | 0x1000;
    delay_us(500*1000);
    REG32(DAC_ANALOG) |= 0x8000;
    REG32(DAC_ANALOG2) |= 0x100;
    REG32(DAC_ANALOG) &= 0xffff8fff;
    REG32(DAC_ANALOG2) &= 0xfffffdff;
    REG32(DAC_ANALOG2) &= 0xfffffbff;
    REG32(DAC_ANALOG2) &= 0xffff3fff;
    if (obscure_variable1 == 0) {
        REG32(DAC_ANALOG2) |= 0xc0;
        REG32(DAC_ANALOG2) = (REG32(DAC_ANALOG2) & 0xffffffc0) | 0x67;
        REG32(DAC_ANALOG2) &= 0xffffdfff;
    }
    if (ic_type == 0x09)
        REG32(DAC_CTL) = (REG32(DAC_CTL) & 0xffffff0f) | 0x70;

    // set volume level
    uint32_t vol = 40 * PLAYBACK_VOLUME_PCT / 100;
    if (vol >= 41)
        vol = 40;
    REG32(DAC_ANALOG) = (REG32(DAC_ANALOG) & 0xfffffe03) | (vol << 2);

    // set/clear mono
    REG32(DAC_CTL) = (REG32(DAC_CTL) & ~BIT(11)) | (USE_S24LE ? BIT(11) : 0);

    REG32(ADC_CTL) |= 0x80000; // Yes, in DAC init code

    /* DAC_ANALOG set/clear bits, likely Mutes for analog mixer */
    REG32(DAC_ANALOG) &= ~(BIT(8) | BIT(9) | BIT(10));  // Likely: Mic, FM, DAC

    REG32(DAC_CTL) |= BIT(0);
    REG32(DAC_FIFOCTL) &= ~BIT(0);
    REG32(DAC_ANALOG) &= ~BIT(0);
    REG32(DAC_CTL) &= 0xfffffcfd;
    if (ic_type == 0x09) {
        REG32(DAC_CTL) &= 0x9fffffff;
    }
    REG32(DAC_FIFOCTL) |= BIT(0);
    REG32(DAC_CTL) |= BIT(1);
    delay_us(20*1000);
    if(ic_type != 0x09)
        REG32(DAC_FIFOCTL) &= 0xfffffff3;
    else
        REG32(DAC_FIFOCTL) &= 0xffff1fff;

    REG32(DAC_FIFOCTL) |= BIT(5);
    REG32(DAC_ANALOG) |=  BIT(0);
    delay_us(1000);

    REG32(DAC_ANALOG) |= BIT(10); // unmute DAC
#endif

#if SOC_VERSION == ATJ2273C

    REG32(CMU_DEVCLKEN) |= BIT(17) | BIT(18) | BIT(8); // DAC & ADC & DMA
    delay(400);

    dump_regs("Before reset");

    REG32(CMU_DEVRST) &= ~(BIT(21) | BIT(22));
    delay(100);
    REG32(CMU_DEVRST) |= BIT(21) | BIT(22);
    delay(400);
    REG32(CMU_AUDIOPLL) = USE_SAMPLERATE | BIT(4);
    delay(400);

    //dump_regs("Default reset");

    const int obscure_variable1 = 1;
    if (obscure_variable1 == 0)
        REG32(DAC_ANALOG2) |= 0x2000;

    REG32(DAC_ANALOG2) |= 0x400;
    REG32(DAC_ANALOG2) |= 0x800;
    REG32(DAC_ANALOG2) |= 0x200;
    REG32(DAC_ANALOG2) = (REG32(DAC_ANALOG2) & 0xffff3fff) | 0x4000;
    REG32(DAC_ANALOG) = (REG32(DAC_ANALOG) & 0xffff8fff) | 0x1000;
    delay_us(500*1000);
    REG32(DAC_ANALOG) |= 0x8000;
    REG32(DAC_ANALOG2) |= 0x100;
    REG32(DAC_ANALOG) &= 0xffff8fff;
    REG32(DAC_ANALOG2) &= 0xfffffdff;
    REG32(DAC_ANALOG2) &= 0xfffffbff;
    REG32(DAC_ANALOG2) &= 0xffff3fff;
    if (obscure_variable1 == 0) {
        REG32(DAC_ANALOG2) |= 0xc0;
        REG32(DAC_ANALOG2) = (REG32(DAC_ANALOG2) & 0xffffffc0) | 0x67;
        REG32(DAC_ANALOG2) &= 0xffffdfff;
    }

    uint32_t vol = 40 * PLAYBACK_VOLUME_PCT / 100;
    if (vol >= 41)
        vol = 40;
    REG32(DAC_ANALOG) = (REG32(DAC_ANALOG) & 0xfffffe03) | (vol << 2);

    REG32(DAC_CTL) = (REG32(DAC_CTL) & ~BIT(11)) | (USE_S24LE ? BIT(11) : 0);

    REG32(ADC_CTL) |= 0x80000; // Yes, in DAC init code

    /* DAC_ANALOG set/clear bits, likely Mutes for analog mixer */
    REG32(DAC_ANALOG) &= ~(BIT(8) | BIT(9) | BIT(10));  // Likely: Mic, FM, DAC

#if 0 /* Not affect playback */
    if (USE_SAMPLERATE == SAMPLERATE_48K) {
        REG32(DAC_REG_18) = 0x12001904;
    } else if (USE_SAMPLERATE == SAMPLERATE_32K) {
        REG32(DAC_REG_18) = 0x13001904;
    } else {
        REG32(DAC_REG_18) = 0x10001904;
    }
    REG32(DAC_REG_1C) = 0;
#endif


    //dump_regs("Before start");

    REG32(DAC_CTL) |= BIT(0);
    REG32(DAC_FIFOCTL) &= ~BIT(0);
    REG32(DAC_ANALOG) &= ~BIT(0);
    REG32(DAC_CTL) &= 0xfffffcfd;

    REG32(DAC_FIFOCTL) |= BIT(0);
    REG32(DAC_CTL) |= BIT(1);
    delay_us(20*1000);

    REG32(DAC_FIFOCTL) &= 0xfffffff3;

    REG32(DAC_FIFOCTL) |= 0x2 << 5;
    REG32(DAC_ANALOG) |=  BIT(0);
    delay_us(1000);

    REG32(DAC_ANALOG) |= BIT(10) | BIT(9) | BIT(8); // unmute DAC

    /* DAC FIFOCTL:
     * bit 0 - FIRT FIFO reset, (same as 225x,227x)
     * bit 4 - FUF FIFO full (same as 227x)
     *
     * DAC_CTL
     * bit 11 - S32LE seems to be working
     */

    UART1_put_hex32(REG32(DAC_FIFOCTL));
    UART1_puts("\r\n");
    uint32_t old_fifo = REG32(DAC_FIFOCTL);
    {
        int top_up_on = 0;
        int32_t *iobuf = (int32_t*)IO_BUFFER;
        int counter = 0;
        while (top_up_on < 120000) {
            uint32_t fifo = REG32(DAC_FIFOCTL);
            if (!(fifo & 0x10)) {
                REG32(DAC_DAT) = iobuf[top_up_on % (960*1)];
                top_up_on++;
            } else {
                while (!(fifo = REG32(DAC_FIFOCTL)) & 0x80)
                    ;
                REG32(DAC_FIFOCTL) = fifo;
            }
            if (fifo & 0x80) {
                //UART1_put_hex32(debug);
                //UART1_puts("\r\n");
//                REG32(DAC_FIFOCTL) = fifo;
//                counter++;
            }
//            old_fifo = fifo;
        }
        UART1_put_dec(counter);
        UART1_puts("\r\n");
    }

#endif

    // prepare DMA cyclic transfer
#if SOC_VERSION == ATJ2259C
    REG32(DMA_CTL) |= 0x10001 << DMA_CHANNEL;
#elif SOC_VERSION == ATJ2273C || SOC_VERSION == ATJ2273S
    REG32(DMA_CTL) |= 0x10000 << DMA_CHANNEL;
#endif
    delay_us(1);

    REG32(DMACH_SRC(DMA_CHANNEL)) = ((uintptr_t)IO_BUFFER) & 0x1fffffff;
    REG32(DMACH_DST(DMA_CHANNEL)) = (DAC_DAT) & 0x1fffffff;
    REG32(DMACH_CNT(DMA_CHANNEL)) = 960 * 4; // in bytes, 1920 samples in mono 960 in stereo

#if SOC_VERSION == ATJ2259C
    REG32(DMACH_MODE(DMA_CHANNEL)) = IRAM_DMA_MODE225X;
#elif SOC_VERSION == ATJ2273C || SOC_VERSION == ATJ2273S
    REG32(DMACH_MODE(DMA_CHANNEL)) = IRAM_DMA_MODE227X;
#endif

    //dump_regs("Before start");
    if (0)
    {
#if SOC_VERSION == ATJ2259C
#define FUF  BIT(11)
#define FEIP BIT(10)
#else
#define FUF  BIT(4)
#define FEIP BIT(7)
#endif
        int i = 0;
        int32_t *iobuf = (int32_t*)IO_BUFFER;
        uint32_t fifoctl, fifoctl2;

        // 665Hz - 30ms means that it is 4x faster than should
        // 960/8000 = 120ms, so it should take:
        // mono   S16LE 24s
        // mono   S32LE 12s
        // stereo S16LE 12s
        // stereo S32LE 6s
        // mono   S24LE ?s
        // stereo S24LE ? 8s ?
        const int timeout = 960*100;
        while (i < timeout) {
            while ((REG32(DAC_FIFOCTL) & FEIP) == 0)
                ;

            int top_up_on = 0;
            while ((REG32(DAC_FIFOCTL) & FUF) == 0) {
                REG32(DAC_DAT) = (int32_t)iobuf[i++ % (960*1)];// * 0x8000;
                top_up_on++;
            }
            REG32(DAC_FIFOCTL) = REG32(DAC_FIFOCTL);
            UART1_put_dec(top_up_on); UART1_putc(' ');
        }
        UART1_puts("\r\n");
    } else {
#if SOC_VERSION == ATJ2259C
        REG32(DMACH_CMD(DMA_CHANNEL)) = 0x21;
#else
        REG32(DMACH_CMD(DMA_CHANNEL)) = 0x01;
#endif
    }

    //dump_regs("After start");

    delay_us(2000000);

    //dump_regs("On finish");

    REG32(DMACH_CMD(DMA_CHANNEL)) = 0;
    REG32(DAC_CTL) &= ~BIT(0);
    REG32(DAC_ANALOG) &= ~BIT(0);
}

static void adc_capture(void)
{
    // TODO setup ADC
    // TODO prepare DMA cyclic transfer
    // TODO start
    // TODO wait for half done
    // TODO analyze captured data
    // TODO visualize captured data
}

static void fm_start(void)
{
    // TODO configure FM IC to known station
    // TODO verify that HP are inserted
    // TODO adc_capture for FM input
    // or
    // TODO route to DAC
}


int main(void)
{
    PMU_init(&pmu_default_config);
    CMU_init(&cmu_default_config);
    CMU_gate_unneeded();
    UART1_setup(115200);

    UART1_puts("PMU,CMU,UART OK, if you see that\r\n");

    // enable amplifier
    REG32(GPIO_AINEN + (3 * AMP_EN_GPIO_PORT * 4)) &= ~(1u << AMP_EN_GPIO_PIN);
    REG32(GPIO_AOUTEN + (3 * AMP_EN_GPIO_PORT * 4)) |= 1u << AMP_EN_GPIO_PIN;
    REG32(GPIO_ADAT + (3 * AMP_EN_GPIO_PORT * 4)) |= 1u << AMP_EN_GPIO_PIN;
    delay_us(1000);


#if SOC_VERSION == ATJ2273C
    REG8(USB_REG_405) |= 0x80; /* Enable IRAM2 for CPU */
#endif

    for (int i = 0; i < 1; i++) {
        v_volume = i;
        dac_play();
    }

    /* disable amp */
    REG32(GPIO_ADAT + (3 * AMP_EN_GPIO_PORT * 4)) &= ~(1u << AMP_EN_GPIO_PIN);
    delay_us(1000);

    UART1_puts("Going back to ADFU\r\n");
    /* let's take some time finishing UART transfer */
    delay(20000);

    BROM_enter_ADFU();
    return 0;
}
