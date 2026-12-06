#include <stdint.h>
#include <stddef.h>

#include "pmu.h"
#include "cmu.h"
#include "uart.h"
#include "timer.h"

#define PMU_VOLTAGE  0
#define GPIO_DETECT  1
#define GPIO_OUT_DET 0
#define REMADC_POLL  0
#define BACKLIGHT    0
#define LCD          0

// battery charge points: FULLY CHARGED 0x37 (0x32 unknown field) 4.1625V (0.375 1 digit)
//                        MEDIUM CHARGE 0x2b (0x28)               3.7125V
//                           DISCHARGED 0x27 (0x25)               3.5625V
//                           COMPLETELY 0x20 (0x1f)               3.2250V
//                           other points: 0x30 -> 0x2b, 0x2e -> 0x29/2a, 0x34->0x30 2b->27 28->27 27->26 27-25 26->25 20->1f 1d->1c

// Didn't get meaning of voltage detect fields (VCVD,VDVD & VCDE,VDDE), they seems writable & keep state (expected to see interrupt or reset, but didn't get that)
// REMADC shows max value (0x3f when battery fully charged) and 0x3e on a half battery, seems unrelated
// REMADC doesn't react at analog joystick position, so unrelated as well
// SD CD gpio doesn't detected.
// Speaker enabled by some pin on GPIO A port.

#if PMU_VOLTAGE

struct iteration {
    uint8_t vcc;
    uint8_t vdd;
};

static const struct iteration sequence[] = {
    { 7, 10, },
    { 6, 10, },
    { 5, 10, },
    { 4, 10, },
    { 3, 10, },
    { 2, 10, },
    { 1, 10, },
    { 0, 10, },
    { 0,  9, },
    { 0,  8, },
    { 0,  7, },
    { 0,  6, },
    { 0,  5, },
    { 0,  4, },
    { 0,  3, },
    { 0,  2, },
    { 0,  1, },
    { 0,  0, },
};

static void enable_voltage_detects(void)
{
    //REG32(PMU_CTL) &= 0x77ffffff;
    REG32(PMU_CTL) |= BIT(13) | BIT(12);
    REG32(INTC_PD) = REG32(INTC_PD);
    REG32(INTC_MSK) = 0;
}

static const char* vcc_str(uint8_t field)
{
    const char* map[] = {
        "2.6",
        "2.7",
        "2.8",
        "2.9",
        "3.0",
        "3.1",
        "3.2",
        "3.3",
    };
    return map[field];
}

static const char* vdd_str(uint8_t field)
{
    const char* map[] = {
        "1.30",
        "1.35",
        "1.40",
        "1.45",
        "1.50",
        "1.55",
        "1.60",
        "1.65",
        "1.70",
        "1.75",
        "1.80",
        "1.85",
        "1.90",
        "1.95",
        "2.00",
        "2.05",
    };
    return map[field];
}

static const char* vcc_det_str(uint8_t field)
{
    const char* map[] = {
        "2.2",
        "2.3",
        "2.4",
        "2.5",
        "2.6",
        "2.7",
        "2.8",
        "2.9",
    };
    return map[field];
}

static const char* vdd_det_str(uint8_t field)
{
    const char* map[] = {
        "1.1",
        "1.2",
        "1.3",
        "1.4",
        "1.5",
        "1.6",
        "1.7",
        "1.8",
    };
    return map[field];
}

static void report_voltages(void)
{
    uint8_t vcvs;
    uint8_t vdvs;
    uint8_t vcvd;
    uint8_t vdvd;
    uint32_t ctl_val = REG32(PMU_CTL);
    vcvs = (ctl_val >> 28) & 7;
    vdvs = (ctl_val >> 2) & 1;
    vdvs |= ((ctl_val >> 24) & 7) << 1;
    vcvd = (ctl_val >> 20) & 7;
    vdvd = (ctl_val >> 16) & 7;

    //UART1_puts("VCC set to: "); UART1_puts(vcc_str(vcvs)); UART1_puts("V\r\n");
    //UART1_puts("VDD set to: "); UART1_puts(vdd_str(vdvs)); UART1_puts("V\r\n");
    //UART1_puts("VCC detect: "); UART1_puts(vcc_det_str(vcvd)); UART1_puts("V\r\n");
    //UART1_puts("VDD detect: "); UART1_puts(vdd_det_str(vdvd)); UART1_puts("V\r\n");
    //UART1_puts("   PMU_CTL: 0x"); UART1_put_hex32(ctl_val); UART1_puts("\r\n");
    UART1_puts(" PMU_LRADC: 0x"); UART1_put_hex32(REG32(PMU_LRADC)); UART1_puts("\r\n");
    //UART1_puts("   PMU_CHG: 0x"); UART1_put_hex32(REG32(PMU_CHG)); UART1_puts("\r\n");
}
#endif

// rest of the keys are separate gpios 2nd wire is GND
// TEST pin goes to radio IC thru capacitor
// panel designed to use 16-bit color, LSBs are GNDed
// panel pinout reference
// https://www.hotmcu.com/7-inch-800x480-tft-lcd-display-touch-panel-standard-40-pin-p-57.html
// LDRHSYNC 32
// LDRVSYNC 33
// LDRD12   17/G4
// LDRD13   18/G5
// LDRD10   15/G2
// LDRD11   16/G3
// LDRD21   10/R5
// LDRDE    34/DE
// LDRD22   11/R6
// SIRQ1    31/OnOff
// LDRD14   19/G6
// NF_ALE used by NF
// LDRD15   20/G7
// NF_RB    NF
// LDRD20   9/R4
// NF_CLE   SD_CMD
// LDRDCLK  30
// LDRD19   8/R3
// SD4..7   ???
// NF_D0..7 NF
// LDRD6    27/B6
// LDRD7    28/B7
// LDR23    12/R7
// LDRD3    24/B3
// LDRD4    25/B4
// LDRD5    26/B5

// 4-7 NF_CEB0..3: 0 is used by NF others not found
// 14 WRB & 16 RDB used by NF
// UREF ~6.3kOhm
// FMINL/R going from radio
// TVREF 47.4kOhm
// 102 Y2 pulled down
// 103/105 X1/Y1 analog joystick
// KSOUT2 ???
// GPIO B16 ???
// NF_RB2 ???
// GPIO A25 ???
// GPIO A15 (DRVVBUS) controls red LED
// rest of keys (L/R shoulders & Select) are connected to ADC (which?) trough resistors.
// power key ?
// HP detect GPIO A26 active low, combined with speaker enable active high
// TV-out detect?
// LEDs?
// GPIOB26 which is obscure, controls the power supply schema of device when it low it will shutdown if powering from battery.

#if LCD
static void wait_for_vblank(int skip_frames)
{
    while (skip_frames-- >= 0) {
        REG32(LCD_STATUS) = 0xf4000000;
        while ((REG32(LCD_STATUS) & BIT(30)) == 0)
            ;
    }
}
#endif

int main(void)
{
    const int change_apply_delay = 10000000;

    PMU_init(&pmu_default_config);
    CMU_init(&cmu_default_config);
    CMU_gate_unneeded();
    UART1_setup(115200);

    UART1_puts("PMU,CMU,UART OK, if you see that\r\n");

#if PMU_VOLTAGE

#if SOC_VERSION != ATJ2259C
#error "Not implemented"
#endif

    // enable voltage detects for VCC and VDD
    enable_voltage_detects();
    // print current values
    delay(change_apply_delay);
    report_voltages();
    UART1_puts("\r\n");
    // setup VCC to 3.3V and lower it down to 2.6V on each iteration
    // setup VDD to 1.8V and lower it down to 1.3V when VCC is already on minimum
    // wait a bit
    // print measured values
    const struct iteration *cur = &sequence[0];
    for (;;) {
        //REG32(PMU_CTL) = (REG32(PMU_CTL) & 0x88fffffb) | (cur->vcc << 28) | ((cur->vdd >> 1) << 24) | ((cur->vdd & 1) << 2);
        delay(change_apply_delay);
        report_voltages();
        //UART1_puts("\r\n");
        //if (cur->vcc == 0 && cur->vdd == 0)
        //    break;
        //cur = cur + 1;
    }
#endif

#if GPIO_DETECT
    REG32(GPIO_AOUTEN) = 0;
    REG32(GPIO_BOUTEN) = 0;
#if SOC_VERSION == ATJ2259C
    REG32(GPIO_AINEN) = ~0u;
    REG32(GPIO_BINEN) = ~(BIT(15) | BIT(14)); /* UART pins */
#elif SOC_FAMILY(SOC_VERSION) == SOC_FAMILY_ATJ227x
    REG32(GPIO_AINEN) = ~(BIT(31) | 0);
    REG32(GPIO_BINEN) = ~0u;
#else
#error "Not supported SoC"
#endif
    for (;;) {
        delay(change_apply_delay);
        UART1_puts(" ADAT: 0x"); UART1_put_hex32(REG32(GPIO_ADAT)); UART1_puts("\r\n");
        UART1_puts(" BDAT: 0x"); UART1_put_hex32(REG32(GPIO_BDAT)); UART1_puts("\r\n");
        UART1_puts("\r\n");
    }
#endif

#if GPIO_OUT_DET
    UART1_puts("Waiting for start\r\n");
    delay(change_apply_delay * 10);
    //REG32(GPIO_BOUTEN) = 0u;
    for (int i = 0; ; i++) {
        uint32_t mask = BIT(i % 32);
        UART1_puts("Trying: mask 0x"); UART1_put_hex32(mask); UART1_puts("\r\n");
        delay(10000);
        //REG32(GPIO_BOUTEN) |= mask;
        for (int j = 0; j < 20; j++) {
            if (j & 1)
                REG32(GPIO_BDAT) |= mask;
            else
                REG32(GPIO_BDAT) &= ~mask;
            delay(change_apply_delay / 20);
        }
        REG32(GPIO_BOUTEN) &= ~mask;
        REG32(GPIO_BDAT) &= ~mask;
    }
#endif
#if REMADC_POLL
#if SOC_VERSION != ATJ2259C
#error "Not implemented"
#endif
    REG32(INTC_PD) = REG32(INTC_PD);
    REG32(INTC_MSK) = 0;
    REG32(PMU_LRADC) = (REG32(PMU_LRADC) & 0xffff) | BIT(30) | (0x00 << 28);
    REG32(PMU_CTL) |= BIT(12);
    delay(1000);
    uint32_t prev_val = ~0u;
    for (;;) {
        uint32_t val = (REG32(PMU_LRADC) >> 22) & 0x3f;
        if (val != prev_val) {
            UART1_puts("ADC: 0x"); UART1_put_hex32(val); UART1_puts("\r\n");
            prev_val = val;
        }
        delay(100);
    }
#endif
#if BACKLIGHT
#if SOC_VERSION != ATJ2259C
#error "Not implemented"
#endif
    // enable clock, enable pwm at max duty
    REG32(CMU_FMCLK) = (REG32(CMU_FMCLK) & 0xffffffc3) | BIT(5);
    REG32(PMU_CHG) = (REG32(PMU_CHG) & 0xffff00ff) | BIT(15) | (0x00 << 8); // lowest number is highest light
    // with BIT(14) set aka PPHS (phase select) we can get backlight shutdown state (with 0 value) and has direct dependency bw number and luminosity
    // with BIT(14) cleared we can get maximal luminosity at number 0 (which can't be acheved without BIT(14) and has reverse dependency
    // HW BUG: curiously when VCC is 3.3V the maximal luminosity isn't good enough
    // best result can be achieved at VCC=2.6V - it gets highest luminosity
    // That's why factory firmware uses VCC=3.1V - because normal 3.3V has insufficient backlight power.
    // Let's set VCC to 2.6V for best showcase.
    REG32(PMU_CTL) = (REG32(PMU_CTL) & 0x8fffffff) | (0x0 << 28);

    for (int i = 0; ; i++) {
        uint32_t orval = BIT(15) | ((i % 32) << 8) | (i & BIT(6) ? BIT(14) : 0);
        REG32(PMU_CHG) = (REG32(PMU_CHG) & 0xffff00ff) | orval;
        UART1_puts("Trying: 0x"); UART1_put_hex32(orval); UART1_puts("\r\n");
        delay(change_apply_delay / 5);
    }
#endif
#if LCD
#if SOC_VERSION != ATJ2259C
#error "Not implemented"
#endif
    REG32(CMU_FMCLK) = (REG32(CMU_FMCLK) & 0xffffffc3) | BIT(5); // PWM freq 32768 hz /32
    REG32(PMU_CHG) = (REG32(PMU_CHG) & 0xffff00ff) | BIT(15) | (0x00 << 8); // max luma
    uint32_t cpuclk = (REG32(CMU_COREPLL) & 0x3f) * 6000000;
    uint32_t div = cpuclk / 9000000;
    uint32_t effective_clock = cpuclk / div;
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
    REG32(GPIO_MFCTL1) = (REG32(GPIO_MFCTL1) & ~BIT(13)) | BIT(31); // switch bw CPU/RGB iface? which pins?
    UART1_puts("LCDCLK: 0x"); UART1_put_hex32(REG32(CMU_LCDCLK)); UART1_puts("\r\n");
    UART1_puts("PixCLK: 0x"); UART1_put_hex32(effective_clock); UART1_puts("\r\n");
    //REG32(SDR_CTL) = (REG32(SDR_CTL) & 0xffff8fff) | 0x5000; // increase DMA4-7 priority to access DRAM.
    REG32(GPIO_MFCTL2) = (REG32(GPIO_MFCTL2) & 0xffff4000) | 0xa524; // TODO decode it, looks like drive strength setup
    REG32(LCD_STATUS) = 0xf8000000; // clear pending irqs and disable all new irqs
    REG32(LCD_SIZE) = (REG32(LCD_SIZE) & 0xfc00fc00) | 0x010f01df; // 480x272
    REG32(LCD_TIMING0) &= 0xffffff0f;
    REG32(LCD_TIMING1)  = 0x0010202b;
    REG32(LCD_TIMING2)  = 0x00a0100c;
    REG32(LCD_PWM) = 0xfdf; // PWM1_DUTY = 0x3f; 100% PWM1_DUTY = 0x1f; 50%
    REG32(LCD_COLOR) = 0x000000;
    //REG32(LCD_CTRL0) = (REG32(LCD_CTRL0) & 0x7ff8ff22) | 0x00010084; // FWCS = keep, I/F = 0b001 18-bit parallel, CC_ODD=keep, CC_EVEN=keep,PAD=keep,VOM=0b10 video px data, DF=0b001 16-BPP (R:5/G:6/B:5), PS=keep, EN=0
    REG32(LCD_CTRL0) = (REG32(LCD_CTRL0) & 0x7ff80322) | 0x000100c4; // drive the panel with default color, EN=0
    REG32(GPIO_BDAT) &= ~BIT(31);
    REG32(GPIO_BOUTEN) |= BIT(31);
    REG32(GPIO_BDAT) |= BIT(31);
    delay(1000);
    UART1_puts("INTC_PD:     0x"); UART1_put_hex32(REG32(INTC_PD)); UART1_puts("\r\n");
    REG32(LCD_CTRL0) |= BIT(0);
#if 1
    delay(change_apply_delay);
    UART1_puts("LCD_CTRL0:   0x"); UART1_put_hex32(REG32(LCD_CTRL0)); UART1_puts("\r\n");
    UART1_puts("LCD_STATUS:  0x"); UART1_put_hex32(REG32(LCD_STATUS)); UART1_puts("\r\n");
    UART1_puts("LCD_SIZE:    0x"); UART1_put_hex32(REG32(LCD_SIZE)); UART1_puts("\r\n");
    UART1_puts("LCD_TIMING0: 0x"); UART1_put_hex32(REG32(LCD_TIMING0)); UART1_puts("\r\n");
    UART1_puts("LCD_TIMING1: 0x"); UART1_put_hex32(REG32(LCD_TIMING1)); UART1_puts("\r\n");
    UART1_puts("LCD_TIMING2: 0x"); UART1_put_hex32(REG32(LCD_TIMING2)); UART1_puts("\r\n");
    UART1_puts("INTC_PD:     0x"); UART1_put_hex32(REG32(INTC_PD)); UART1_puts("\r\n");
#endif
    for(int nframes = 3; ;) {
        REG32(LCD_COLOR) = 0x000000;
        wait_for_vblank(nframes);
        REG32(LCD_COLOR) = 0x0000ff;
        wait_for_vblank(nframes);
        REG32(LCD_COLOR) = 0x00ff00;
        wait_for_vblank(nframes);
        REG32(LCD_COLOR) = 0x00ffff;
        wait_for_vblank(nframes);
        REG32(LCD_COLOR) = 0xff0000;
        wait_for_vblank(nframes);
        REG32(LCD_COLOR) = 0xff00ff;
        wait_for_vblank(nframes);
        REG32(LCD_COLOR) = 0xffff00;
        wait_for_vblank(nframes);
        REG32(LCD_COLOR) = 0xffffff;
        wait_for_vblank(nframes);
    }
#endif
    return 0;
}
