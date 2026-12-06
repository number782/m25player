/*
 * This app used to fast boot linux from usb
 * it combines BROM ADFU emulation from usb example
 * and init code from boot_linux example.
 */
#include <stddef.h>

#include "pmu.h"
#include "cmu.h"
#include "uart.h"
#include "brom.h"
#include "timer.h"
#include "dram.h"
#include "mips24k.h"

#define __maybe_unused __attribute__((unused))

#if SOC_VERSION == ATJ2259C
#define OUT1STADDR_DEFAULT (0x0000)
#define IN2STADDR_DEFAULT  (0x0800)
#define USBEIRQ_DEFAULT    (0x50)
#elif SOC_FAMILY(SOC_VERSION) == SOC_FAMILY_ATJ227x
#define OUT1STADDR_DEFAULT (0x0080)
#define IN2STADDR_DEFAULT  (0x0880)
#define USBEIRQ_DEFAULT    (0x88)
#else
# error "Unsupported SoC"
#endif

extern void target_flush_caches(void);

typedef void (*kernel_entry_fp)(uint32_t arg0, uint32_t arg1, uint32_t arg2, uint32_t arg3);
static kernel_entry_fp kernel_entry = (kernel_entry_fp)0x80100000;

// 288/144/72/96  - 14.9 fps default, reliable (4+hrs) even on 1.6V VDD
// 288/144/72/96/1.80 - 15.1 fps (CL3 0xb0b) 64k page (not enough mem for udev) seems that it has a little benefit
// 300/150/75/100 - 16.3 fps reliable(2+hrs) on 1.7V VDD
// 318 on 1.8V - fault paging
// 324 on 1.8V - fault paging
// 324/162/81/108 - 17.7 fps on 1.9V VDD (CL2 0xa0a) looks stable 1.5hrs
// 330/165/83/110 - 18.5 fps
// 360/180/90/90  - 16.9 fps
// 366/183/92/92  - 17.4 fps
// 372/186/93/93  - 17.7 fps
// 360/180/60/120/2.05 - 20.4 fps (CL3 0xb0b) relatively stable
// 378/189/63/126/2.05 - ? fps (CL3 0xb0b) - no boot
// 378/189/63/126/2.05 - ? fps (CL3 0xb0d) - no boot
// 342/171/86/114/2.00 - ? fps (CL3 0xb0b) - no boot
// 342/171/57/114/2.00 - 19.4 fps (CL3 0xb0b)
// 342/171/57/114/2.00 - 19.4 fps (CL2 0xb0b) looks stable 45 mins
// 342/171/57/114/1.80 - 19.4 fps (CL3 0xb0b) looks stable too 30 mins
// 342/171/57/114/1.80 - 19.8 fps -//- RFSH doubled
// 342/171/57/114/1.80 - 31.56 fps (0x33 0xb0c 0xb0db9394 0x6b6) unstable
// 360/120/60/90/2.05  - 28.37 fps (0x33 0xb0c 0xb0db9394 0x6b6) !!!stable
// 360/120/60/120/2.05 - 32.93 fps (0x33 0xb0c 0xb0db9394 0x6b6) unstable
// 342/171/57/114/2.05 -       fps (0x33 0xb0c 0xb0db9394 0x6b6) unstable
// 324/162/81/108/1.80 - 25.90 fps (0x33 0xb0c 0xb0db9394 0x6b6) stable
// 324/162/81/108/1.80 - 25.99 fps (0x33 0xa0a 0xb0db9394 0x6b6) ?
// 324/162/81/108/1.80 - 26.51 fps (0x33 0xa0a 0x90519194 0x6b6) ?
// 360/180/60/120/2.05 - 29.71 fps (0x33 0xa0a 0x90519194 0x6b6) unstable, stabler when charged
// 360/180/90/120/2.05 - 29.71 fps (0x33 0xa0a 0x90519194 0x6b6) unstable, stabler when charged
// 360/120/60/120/2.05 - 29.22 fps (0x33 0xa0a 0x90519194 0x6b6) unstable
// 360/120/60/120/2.05 - 29.22 fps (0x33 0xb0c 0x90519194 0x6b6) ?
// 360/180/60/120/2.05 - 29.00 fps (0x33 0xb0c 0xb0db9394 0x1d4) looks stable
// 360/180/60/120/1.95 - 29.04 fps (0x33 0xb0c 0xb0db9394 0x1d4) looks stable 3hrs, stuck when discharged
// 360/180/60/120/1.85 -       fps (0x33 0xb0c 0xb0db9394 0x1d4) unstable
// 360/180/60/120/1.90 -       fps (0x33 0xb0c 0xb0db9394 0x1d4) not boot


#if SOC_VERSION == ATJ2259C

// best overclock: CLK:360/180/60/120 VDD:1.95 SDRAM:0x33/0xb0c/0x90519194/0x6b6

const cmu_config_t cmu_overclock_config = {
    .core_pll_freq_hz   = 360 * 1000 * 1000U,
    .cpu_freq_hz        = 360 * 1000 * 1000U,
    .system_freq_hz     = 180 * 1000 * 1000U,
    .peripheral_freq_hz =  60 * 1000 * 1000U,
};

const pmu_config_t pmu_overclock_config = {
    .vcc_voltage_mv = 3300,
    .vdd_voltage_mv = 1950,
};
# define DRAM_CLK 120
#elif SOC_VERSION == ATJ2273S
// Best so far           516/129/65/180@3.1/1.60/2.5 (op) sometimes hungs apps
// Promising             528/132/66/216@3.1/1.65/2.5 (op) sometimes crashes apps
// Best reliable         510/127/64/216@3.1/1.60/2.5 (op)
// Maximium stable AHB is ~150MHz, at ~160 USB stops working, at ~170 display corrupted
// Good to be stable max 480/120/60/180@3.1/1.50/2.5 (op)
// Hanged during play    480/120/60/180@3.1/1.45/2.5
// Not booting (mmc)     480/120/60/180@3.1/1.40/2.5
// Good to be stable     450/150/50/180@3.1/1.40/2.5 (op)
// Not booting           450/150/50/180@3.1/1.35/2.5
// Not booting (mmc)     420/140/47/180@3.1/1.30/2.5
// Hanged during play    420/140/47/180@3.1/1.35/2.5
// Good to be stable     390/130/65/180@3.1/1.30/2.5 (op)
// Not booting           390/130/65/180@3.1/1.20/2.5
// Hanged during play    360/120/60/180@3.1/1.20/2.5
// Hanged during play    360/120/40/180@3.1/1.20/2.5
// None works with VDD == 1.2V && DRAM_CLK=180MHz 168 looks unstable, 156 ok
// Good to be stable     360/120/60/156@3.1/1.20/2.5 (op)
// None works with VDD < 1.2V
// Display doesn't init   60/ 30/15/168@3.1/1.20/2.5
// Hanged during play    120/ 60/30/180@3.1/1.20/2.5
// Seems stable          120/ 60/30/156@3.1/1.20/2.5 (op) - good for idle
//
#if 0 /* don't use with cpufreq enabled kernels */
const cmu_config_t cmu_overclock_config = {
    .core_pll_freq_hz   = 510 * 1000 * 1000U,
    .cpu_freq_hz        = 510 * 1000 * 1000U,
    .system_freq_hz     = 127 * 1000 * 1000U,
    .peripheral_freq_hz =  64 * 1000 * 1000U,
};

const pmu_config_t pmu_overclock_config = {
    .vcc_voltage_mv = 3100,
    .vdd_voltage_mv = 1600,
    .ddr_voltage_mv = 2500,
};
# define DRAM_CLK 216
#else /* for cpufreq enabled kernels */
const cmu_config_t cmu_overclock_config = {
    .core_pll_freq_hz   = 300 * 1000 * 1000U,
    .cpu_freq_hz        = 300 * 1000 * 1000U,
    .system_freq_hz     =  75 * 1000 * 1000U,
    .peripheral_freq_hz =  38 * 1000 * 1000U,
};

const pmu_config_t pmu_overclock_config = {
    .vcc_voltage_mv = 3300,
    .vdd_voltage_mv = 1300,
    .ddr_voltage_mv = 2500,
};
# define DRAM_CLK 180
#endif
#elif SOC_VERSION == ATJ2273C

// Beats easily           510/128/64/156@3.3/1.30/2.5
// !ok                    540/135/68/156@3.3/1.30/2.5 no-boot
// !ok                    540/135/68/156@3.3/1.35/2.5 boot crash
// Looks ok               540/135/68/156@3.3/1.40/2.5 no crash in 4 minutes
// !ok                    570/143/72/156@3.3/1.40/2.5 no-boot
// Looks ok               570/143/72/156@3.3/1.45/2.5 no crash in 10 minutes
// !ok                    600/150/75/156@3.3/1.45/2.5 no-boot
// !ok                    600/150/75/156@3.3/1.50/2.5 crash
// Looks ok               600/150/75/156@3.3/1.55/2.5 no crash in 15 minutes
// !ok                    630/158/79/156@3.3/1.55/2.5 crash
// !ok                    630/158/79/156@3.3/1.60/2.5 crash on long run
// !ok                    630/158/79/156@3.3/1.65/2.5 crash
// !ok                    624/156/78/156@3.3/1.60/2.5 crash
// !ok                    618/155/78/156@3.3/1.65/2.5 not reliable
// !ok                    612/153/77/192@3.3/1.65/2.5 not reliable but more reliable than 618
// ?ok                    606/152/76/192@3.3/1.65/2.5


#if 0 /* don't use with cpufreq enabled kernels */
const cmu_config_t cmu_overclock_config = {
    .core_pll_freq_hz   = 600 * 1000 * 1000U,
    .cpu_freq_hz        = 600 * 1000 * 1000U,
    .system_freq_hz     = 150 * 1000 * 1000U,
    .peripheral_freq_hz =  75 * 1000 * 1000U,
};

const pmu_config_t pmu_overclock_config = {
    .vcc_voltage_mv = 3300,
    .vdd_voltage_mv = 1600,
    .ddr_voltage_mv = 2500,
};
# define DRAM_CLK 204
#else
const cmu_config_t cmu_overclock_config = {
    .core_pll_freq_hz   = 300 * 1000 * 1000U,
    .cpu_freq_hz        = 300 * 1000 * 1000U,
    .system_freq_hz     =  75 * 1000 * 1000U,
    .peripheral_freq_hz =  38 * 1000 * 1000U,
};
# define pmu_overclock_config pmu_default_config
# define DRAM_CLK 192
#endif

#else
# define cmu_overclock_config cmu_default_config
# define pmu_overclock_config pmu_default_config
# if SOC_VERSION == ATJ2259C
#  define DRAM_CLK 96
# elif SOC_VERSION == ATJ2273S
#  define DRAM_CLK 168
# elif SOC_VERSION == ATJ2273C
#  define DRAM_CLK 156
# else
#  error "Unknown SoC"
# endif
#endif

static void init_step1(void)
{
    UART1_puts("Step 1: enable DRAM\r\n");

    dram_init(DRAM_CLK);
    target_flush_caches();

    uint32_t cap = dram_get_capacity();
    UART1_puts("DRAM capacity: ");
    UART1_put_dec(cap / 1024 / 1024);
    UART1_puts("MiB\r\n");

    UART1_puts("Step 1.5: go to BROM ADFU for kernel uploading ...\r\n");
}

static void init_step2(void)
{
    UART1_puts("Step 2: launch the kernel\r\n");
    COP0_enable_dsp(); /* This allows execute kernel, built with -mdsp enabled */
    COP0_enable_corextend(); /* This allows CorExtend */
    target_flush_caches();

#if SOC_VERSION == ATJ2259C
    // increase DMA4,5 priority to access DRAM, disparage DMAs6,7
    UART1_puts("Tune DRAM access priority\r\n");
    REG32(SDR_CTL) = (REG32(SDR_CTL) & 0xffff8fff) | 0x5000;
    // PWM freq source to HOSC/8 selected.
    UART1_puts("Change Backlight PWM clock source to HOSC/8\r\n");
    REG32(CMU_FMCLK) = (REG32(CMU_FMCLK) & 0xffffffc3) | BIT(5) | BIT(4);
#endif

#if SOC_VERSION == ATJ2273C || SOC_VERSION == ATJ2273S
    // reparent PWM1 to HOSC for proper pwm working in linux
    UART1_puts("Reparenting PWM1 to HOSC\r\n");
    REG32(CMU_PWM1CLK) = 0x1010;
#if SOC_VERSION == ATJ2273C
    /* Likely some gate bit, but can't move that to linux
     * because obscure clock connections (source,sink,etc) */
    REG32(CMU_LCDPLL) = BIT(2);
#endif
#endif

    UART1_puts("Jumping to the kernel\r\n");
    delay(20000);
    kernel_entry(0, 0, 0, 0);
    UART1_puts("Unexpected return from the kernel\r\n");
}


static void __maybe_unused phy_reg_write(uint8_t data, uint8_t address)
{
    uint8_t first = address & 0x0f;
    uint8_t second = address >> 4;
#if SOC_VERSION == ATJ2259C
    uint8_t keep_bits = REG8(USB_VDCTRL) & 0x80;
#elif SOC_FAMILY(SOC_VERSION) == SOC_FAMILY_ATJ227x
    const uint8_t keep_bits = 0;
#endif

    REG8(USB_VDSTATUS) = data;
    // memory barrier should be here
    delay(1);
    REG8(USB_VDCTRL) = keep_bits | 0x10 | first;
    delay(1); // > 33.3ns
    REG8(USB_VDCTRL) = keep_bits | 0x00 | first;
    delay(1); // > 33.3ns
    REG8(USB_VDCTRL) = keep_bits | 0x10 | first;
    delay(1); // > 33.3ns
    REG8(USB_VDCTRL) = keep_bits | 0x10 | second;
    delay(1); // > 33.3ns
    REG8(USB_VDCTRL) = keep_bits | 0x00 | second;
    delay(1); // > 33.3ns
    REG8(USB_VDCTRL) = keep_bits | 0x10 | second;
}

#define UIV_SUDAV    0x00 // Owl's UIV_SUDAV    0x01
#define UIV_USBRESET 0x10 // Owl's UIV_USBRESET 0x05
#define UIV_HSPEED   0x14 // Owl's UIV_HSPEED   0x06
#define UIV_EP0IN    0x18 // Owl's UIV_EP0IN    0x20
#define UIV_EP1IN    0x24 // Owl's UIV_EP1IN    0x21
#define UIV_EP1OUT   0x28 // Owl's UIV_EP1OUT   0x51
#define UIV_EP2IN    0x30 // Owl's UIV_EP1IN    0x22
#define UIV_OTGIRQ   0xd8 // Owl's UIV_OTGIRQ   0xd8
/*
 * extrapolating UIV_EPxIN and UIV_EPxOUT, TODO verify
 */
#define UIV_EP3IN    0x3c
#define UIV_EP4IN    0x48
#define UIV_EP5IN    0x54
#define UIV_EP0OUT   0x1c
#define UIV_EP2OUT   0x34
#define UIV_EP3OUT   0x40
#define UIV_EP4OUT   0x4c
#define UIV_EP5OUT   0x58

enum setup_request_enum {
    GET_STATUS        = 0x00,
    CLEAR_FEATURE     = 0x01,
    SET_FEATURE       = 0x03,
    SET_ADDRESS       = 0x05,
    GET_DESCRIPTOR    = 0x06,
    SET_DESCRIPTOR    = 0x07,
    GET_CONFIGURATION = 0x08,
    SET_CONFIGURATION = 0x09,
    GET_INTERFACE     = 0x0a,
    SET_INTERFACE     = 0x11,
    SYNCH_FRAME       = 0x12,
};

union usb_setup_packet {
    struct {
        uint8_t  request_type;
        uint8_t  request;
        uint16_t value;
        uint16_t index;
        uint16_t length;
    };
    uint32_t raw[2];
};

static const uint8_t desc1_hs[] = {
    0x12, 0x01, 0x00, 0x02,
    0x00, 0x00, 0x00, 0x40,
    0xd6, 0x10, // ven:0x10d6
#if SOC_FAMILY(SOC_VERSION) == SOC_FAMILY_ATJ227x
    0xd6, 0x10, // dev:0x10d6
#elif SOC_VERSION == ATJ2259C
    0x02, 0xff, // dev:0xff02
#endif
    0x00, 0x01, 0x00, 0x00,
    0x00, 0x01,
};

static const uint8_t desc1_fs[] = {
    0x12, 0x01, 0x00, 0x02,
    0x00, 0x00, 0x00, 0x40,
    0xd6, 0x10, // ven:0x10d6
#if SOC_FAMILY(SOC_VERSION) == SOC_FAMILY_ATJ227x
    0xd6, 0x10, // dev:0x10d6
#elif SOC_VERSION == ATJ2259C
    0x02, 0xff, // dev:0xff02
#endif
    0x00, 0x01, 0x00, 0x00,
    0x00, 0x01,
};

static const uint8_t desc2_hs[] = {
    0x09, 0x02, 0x20, 0x00,
    0x01, 0x01, 0x00, 0x80,
    0x96,
    0x09, 0x04, 0x00, 0x00,
    0x02, 0xff, 0xff, 0xff,
    0x00,
    0x07, 0x05, 0x01, 0x02,
    0x00, 0x02, 0x00,
    0x07, 0x05, 0x82, 0x02,
    0x00, 0x02, 0x00,
};

static const uint8_t desc2_fs[] = {
    0x09, 0x02, 0x20, 0x00,
    0x01, 0x01, 0x00, 0x80,
    0x96,
    0x09, 0x04, 0x00, 0x00,
    0x02, 0xff, 0xff, 0xff,
    0x00,
    0x07, 0x05, 0x01, 0x02,
    0x40, 0x00, 0x00,
    0x07, 0x05, 0x82, 0x02,
    0x40, 0x00, 0x00,
};

static const uint8_t desc3[] = {
    0x04, 0x03, 0x09, 0x04,
};

static const uint8_t desc6_hs[] = {
    0x0a, 0x06, 0x00, 0x02,
    0x00, 0x00, 0x00, 0x40,
    0x01, 0x00,
};

static const uint8_t desc6_fs[] = {
    0x0a, 0x06, 0x00, 0x02,
    0x00, 0x00, 0x00, 0x40,
    0x01, 0x00,
};

static const uint8_t desc7_hs[] = {
    0x09, 0x07, 0x20, 0x00,
    0x01, 0x01, 0x00, 0x80,
    0x96,
    0x09, 0x04, 0x00, 0x00,
    0x02, 0xff, 0xff, 0xff,
    0x00,
    0x07, 0x05, 0x01, 0x02,
    0x40, 0x00, 0x00,
    0x07, 0x05, 0x82, 0x02,
    0x40, 0x00, 0x00,
};

static const uint8_t desc7_fs[] = {
    0x09, 0x07, 0x20, 0x00,
    0x01, 0x01, 0x00, 0x80,
    0x96,
    0x09, 0x04, 0x00, 0x00,
    0x02, 0xff, 0xff, 0xff,
    0x00,
    0x07, 0x05, 0x01, 0x02,
    0x00, 0x02, 0x00,
    0x07, 0x05, 0x82, 0x02,
    0x00, 0x02, 0x00,
};

static int usbreset_event_no = 0;
static int highspeed_enabled = 0;
static uint32_t active_configuration = 0;
static uint32_t current_device_status = 0;
static uint32_t current_iface_status = 0;
static uint32_t alternative_interface = 0;
static uint32_t endpoint_01_enabled = 0;
static uint32_t endpoint_82_enabled = 0;

#define EP0CS_HSNAK (1 << 1)
#define EP0CS_STALL (1 << 0)

static void sudav_ack(void)
{
    REG8(USB_INXIRQ) = 1 << 0;
    REG8(USB_EP0CS) = EP0CS_HSNAK;
}

static void sudav_nak(void)
{
    REG8(USB_EP0CS) = EP0CS_STALL;
}

/* 2259 - same */
static void sudav_send_response(const void* desc,
                                uint8_t desc_len,
                                uint16_t max_len)
{
    if (max_len < desc_len)
        desc_len = max_len;

    int iters = desc_len / 4;
    if (desc_len & 3) {
        iters++;
    }

    int i = 0;
    while (iters) {
        REG32(USB_EP0INDATA_W0 + 4 * i) = ((const uint32_t*)desc)[i];
        iters--;
        i++;
    }
    REG8(USB_IN0BC) = desc_len;

    /* wait for IN completion */
    while ((REG8(USB_EP0CS) & 4) != 0)
        ;

    REG8(USB_INXIRQ) = 1 << 0;
    REG8(USB_EP0CS) &= 0xfe;
}

static void handle_sudav(void)
{
    union usb_setup_packet pkt;

    pkt.raw[0] = REG32(USB_SETUPDATA_W0);
    pkt.raw[1] = REG32(USB_SETUPDATA_W1);

    switch (pkt.request_type) {
    case 0x00: // Standard Device Requests (SET)
        switch (pkt.request) {
        case CLEAR_FEATURE:
            sudav_nak();
            break;
        case SET_FEATURE:
#if SOC_FAMILY(SOC_VERSION) == SOC_FAMILY_ATJ227x
            if (pkt.value != 0x0002)
#elif SOC_VERSION == ATJ2259C
            if ((pkt.value & 0x7fff) != 0x0002)
#endif
                sudav_nak();
            break;
        case SET_ADDRESS:
            // don't do sudav_nak
            // assuming that address is accepted in silicon
            break;
        case SET_DESCRIPTOR:
            sudav_nak();
            break;
        case SET_CONFIGURATION:
            if ((pkt.value & 0xff) < 2) {
                active_configuration = pkt.value & 0xff;

                REG16(USB_OUT1STADDR) = OUT1STADDR_DEFAULT;
                REG16(USB_IN2STADDR) = IN2STADDR_DEFAULT;
                if (highspeed_enabled) {
                    /* max 512 */
                    REG8(USB_HCIN1MAXPCKL) = 0;
                    REG8(USB_HCIN1MAXPCKH) = 2;
                    REG8(USB_HCOUT2MAXPCKL) = 0;
                    REG8(USB_HCOUT2MAXPCKH) = 2;
                } else {
                    /* max 64 */
                    REG8(USB_HCIN1MAXPCKL) = 0x40;
                    REG8(USB_HCIN1MAXPCKH) = 0;
                    REG8(USB_HCOUT2MAXPCKL) = 0x40;
                    REG8(USB_HCOUT2MAXPCKH) = 0;
                }
                REG8(USB_OUT1CON) = 0x88;
                REG8(USB_ENDPRST) = 0x01;
                REG8(USB_ENDPRST) = 0x41;
                REG8(USB_OUTXIRQ) = 1 << 1;
                REG8(USB_OUTXIEN) = 1 << 1;

                REG8(USB_IN2CON)  = 0x88;
                REG8(USB_ENDPRST) = 0x12;
                REG8(USB_ENDPRST) = 0x52;

                sudav_ack();
            } else {
                sudav_nak();
            }
            break;
        default:
            sudav_nak();
            break;
        }
        break;

    case 0x80: // Standard Device Requests (GET)
        switch (pkt.request) {
        case GET_STATUS:
            sudav_send_response(&current_device_status, 2, pkt.length);
            break;
        case GET_DESCRIPTOR:
            switch (pkt.value >> 8) {
            case 0x01:
                if (highspeed_enabled)
                    sudav_send_response(desc1_hs, sizeof(desc1_hs), pkt.length);
                else
                    sudav_send_response(desc1_fs, sizeof(desc1_fs), pkt.length);
                break;
            case 0x02:
                if (highspeed_enabled)
                    sudav_send_response(desc2_hs, sizeof(desc2_hs), pkt.length);
                else
                    sudav_send_response(desc2_fs, sizeof(desc2_fs), pkt.length);
                break;
            case 0x03:
                if ((pkt.value & 0xff) == 0) // descriptor type check
                    sudav_send_response(desc3, sizeof(desc3), pkt.length);
                else
                    sudav_nak();
                break;
            case 0x06:
                if (highspeed_enabled)
                    sudav_send_response(desc6_hs, sizeof(desc6_hs), pkt.length);
                else
                    sudav_send_response(desc6_fs, sizeof(desc6_fs), pkt.length);
                break;
            case 0x07:
                if (highspeed_enabled)
                    sudav_send_response(desc7_hs, sizeof(desc7_hs), pkt.length);
                else
                    sudav_send_response(desc7_fs, sizeof(desc7_fs), pkt.length);
                break;
            default:
                sudav_nak();
                break;
            }
            break;
        case GET_CONFIGURATION:
            sudav_send_response(&active_configuration, 1, pkt.length);
            break;
        default:
            sudav_nak();
            break;
        }
        break;

    case 0x01: // Standard Interface Requests (SET)
        switch (pkt.request) {
        case CLEAR_FEATURE:
            sudav_nak();
            break;
        case SET_FEATURE:
            sudav_nak();
            break;
        case SET_INTERFACE:
            /* BUG in BROM (2273c & 2259):
             * they handle 0x0b (aka 11) instead of 0x11 (17) */
            if (pkt.value == 0 && pkt.index == 0)
                sudav_ack();
            else
                sudav_nak();
            break;
        default:
            sudav_nak();
            break;
        }
        break;

    case 0x81: // Standard Interface Requests (GET)
        switch (pkt.request) {
        case GET_STATUS:
            if (pkt.index == 0)
                sudav_send_response(&current_iface_status, 2, pkt.length);
            else
                sudav_nak();
            break;
        case GET_INTERFACE:
            if (pkt.index == 0)
                sudav_send_response(&alternative_interface, 1, pkt.length);
            else
                sudav_nak();
            break;
        default:
            sudav_nak();
            break;
        }
        break;

    case 0x02: // Standard Endpoint Requests (SET)
        switch (pkt.request) {
        case CLEAR_FEATURE:
            if (pkt.value == 0 && pkt.index == 0x01) {
                endpoint_01_enabled = 0;
                REG8(USB_OUT1CON) = 0x88;
                sudav_ack();
            } else if (pkt.value == 0 && pkt.index == 0x82) {
                endpoint_82_enabled = 0;
                REG8(USB_IN2CON) = 0x88;
                sudav_ack();
            } else {
                sudav_nak();
            }
            break;
        case SET_FEATURE:
            if (pkt.value == 0 && pkt.index == 0x01) {
                endpoint_01_enabled = 1;
                REG8(USB_OUT1CON) = 0xc8;
                sudav_ack();
            } else if (pkt.value == 0 && pkt.index == 0x82) {
                endpoint_82_enabled = 1;
                REG8(USB_IN2CON) = 0xc8;
                sudav_ack();
            } else {
                sudav_nak();
            }
            break;
        default:
            sudav_nak();
            break;
        }
        break;

    case 0x82: // Standard Endpoint Requests (GET)
        switch (pkt.request) {
        case GET_STATUS:
            if (pkt.index == 1) {
                sudav_send_response(&endpoint_01_enabled, 2, pkt.length);
            } else if (pkt.index == 0x82) {
                sudav_send_response(&endpoint_82_enabled, 2, pkt.length);
            } else {
                sudav_nak();
            }
            break;
        case SYNCH_FRAME:
            // nothing to do
            sudav_nak();
            break;
        default:
            sudav_nak();
            break;
        }
        break;
    }
}

#define USBS_REQ_MAGIC 0x43425355 // "USBC"
#define USBS_RSP_MAGIC 0x53425355 // "USBS"
static void send_cmd_response(uint8_t code)
{
    uint8_t tmp;

    REG8(USB_USBEIRQ) = USBEIRQ_DEFAULT;
    REG8(USB_OUTXIRQ) = 1 << 1;

    REG32(USB_FIFO2DATA) = USBS_RSP_MAGIC;
    REG32(USB_FIFO2DATA) = 0;
    REG32(USB_FIFO2DATA) = 0;
    REG32(USB_FIFO2DATA) = (uint32_t)code;

    REG8(USB_IN2BCL) = 13; // data len ?
    REG8(USB_IN2BCH) = 0;
    REG8(USB_IN2CS) = 13;  // data len ?

    // wait for completion
    do {
      tmp = REG8(USB_IN2CS);
    } while ((tmp & 2) != 0);
}

static void de_shuffle(uint32_t *in_out, uint32_t len)
{
    while (len >= 12) {
        uint32_t in0 = in_out[0];
        uint32_t in1 = in_out[1];
        uint32_t mid0 = ((in0 >> 16) & 0xff) | ((in0 >> 24) << 16) | ((in1 >> 24) << 24) | ((in1 >> 8) & 0xff00);
        uint32_t mid1 = (in1 & 0xff) | ((in1 & 0xff00) << 8) | ((in0 & 0xff00) << 16) | ((in0 << 8) & 0xff00);
        in_out[0] = (mid0 << 16) | (mid1 & 0xffff);
        in_out[1] = (mid0 >> 16) | (mid1 & 0xffff0000);
        in_out += 3;
        len -= 12;
    }
}

static const uint8_t xortab[256] = {
    0x9b, 0x94, 0xf6, 0x9e, 0x2f, 0x0a, 0x40, 0xfd, 0x9a, 0x78, 0x2c, 0xdd, 0x4f, 0x96, 0x5e, 0xdd,
    0xc9, 0x01, 0xd3, 0x9d, 0x71, 0x8f, 0xda, 0xbb, 0xc1, 0xdf, 0x5f, 0x01, 0xaa, 0x35, 0x6f, 0xdc,
    0x33, 0x85, 0xf9, 0x10, 0x64, 0xce, 0xd2, 0xab, 0x62, 0xaa, 0xfc, 0x37, 0xdb, 0x22, 0x28, 0x34,
    0xa4, 0xc6, 0x79, 0xc6, 0xa1, 0xfe, 0x8b, 0xaa, 0xe6, 0x9b, 0xb4, 0x6e, 0x1b, 0xb1, 0x8a, 0xe2,
    0x25, 0xa9, 0xa5, 0xca, 0x03, 0x92, 0xa6, 0xd5, 0xf5, 0xb8, 0x77, 0xd3, 0xe4, 0x78, 0xd5, 0x22,
    0xfe, 0x52, 0x0c, 0x69, 0xa1, 0x40, 0x02, 0x89, 0x7a, 0x46, 0x77, 0xd1, 0xee, 0x4b, 0x8b, 0x72,
    0xb8, 0x27, 0x81, 0x32, 0xd4, 0xfd, 0xc2, 0x64, 0x9c, 0xcb, 0x25, 0x17, 0x32, 0x3f, 0x6d, 0x8e,
    0x1d, 0xcd, 0x14, 0xf0, 0x37, 0xfe, 0x47, 0x41, 0xc6, 0x0b, 0x31, 0x91, 0xe9, 0xaa, 0x7c, 0x73,
    0x36, 0x28, 0x15, 0xb1, 0xa1, 0xb8, 0x30, 0x3e, 0x9f, 0x0b, 0x8d, 0x6c, 0x8c, 0x20, 0xf9, 0x5f,
    0x4a, 0x5e, 0x17, 0xc2, 0x2c, 0xe0, 0x60, 0xb8, 0x12, 0x10, 0x69, 0x16, 0xd5, 0x77, 0x64, 0xcf,
    0xe5, 0xd3, 0xea, 0xb0, 0x30, 0x6a, 0xf8, 0x4d, 0x46, 0x9f, 0x37, 0x3b, 0xbb, 0xc3, 0x80, 0x7f,
    0xcd, 0x2d, 0x9f, 0x47, 0x47, 0x8d, 0x57, 0xd8, 0xa6, 0x7d, 0xa7, 0xc8, 0x79, 0x59, 0x4c, 0x6d,
    0x0e, 0x51, 0x87, 0x95, 0x4a, 0xbc, 0x20, 0x77, 0xd9, 0xaf, 0xab, 0xea, 0x88, 0xcf, 0x0a, 0xd5,
    0xee, 0x63, 0x33, 0xe7, 0x52, 0xae, 0x34, 0x88, 0xc9, 0x7b, 0x74, 0x0f, 0x9f, 0xf9, 0x3b, 0x35,
    0xf8, 0xc9, 0x74, 0xc9, 0xb7, 0x56, 0xb2, 0xa6, 0x9f, 0x65, 0x72, 0xe3, 0xb8, 0xed, 0xa0, 0x49,
    0xf5, 0x28, 0x5c, 0x0a, 0x13, 0xea, 0xfd, 0xaf, 0xc4, 0x32, 0x56, 0x53, 0x0d, 0xfe, 0x39, 0x0f,
};

static const uint8_t xortab2[256] = {
    0xed, 0x64, 0x3a, 0xb5, 0x3f, 0xdf, 0xb5, 0xc1, 0xe1, 0xe7, 0x13, 0x8c, 0x16, 0xc4, 0x48, 0xc3,
    0x29, 0xa3, 0xa0, 0x18, 0x54, 0xea, 0xbc, 0x37, 0xdf, 0xc9, 0xd7, 0xfc, 0x8c, 0x11, 0x4f, 0xe3,
    0x33, 0x4a, 0x60, 0xc0, 0xaa, 0x00, 0x32, 0xb0, 0xe7, 0x5d, 0x16, 0x4f, 0x69, 0xfd, 0x0c, 0x2b,
    0xd4, 0xfd, 0x8a, 0x79, 0xdb, 0x55, 0x78, 0x07, 0x62, 0x68, 0x7f, 0x72, 0xe4, 0xda, 0x83, 0x99,
    0x13, 0xa2, 0x6e, 0x51, 0xbf, 0x60, 0x30, 0x5b, 0xf9, 0xf0, 0x04, 0x93, 0x78, 0x3f, 0xf4, 0x69,
    0x3c, 0x5d, 0x9f, 0x95, 0x70, 0xd4, 0x3a, 0x07, 0x95, 0x39, 0xd5, 0x1d, 0xdd, 0x00, 0xdf, 0x19,
    0xd5, 0x94, 0xed, 0xd2, 0x47, 0xa8, 0xb7, 0xaa, 0x5f, 0xc7, 0x63, 0xbf, 0x0c, 0x33, 0x07, 0x66,
    0xa9, 0xec, 0x69, 0xd5, 0xdd, 0x0f, 0x09, 0x1f, 0xc0, 0x61, 0x61, 0x66, 0x3f, 0x2c, 0x6b, 0x4b,
    0xc1, 0x4a, 0x64, 0xaa, 0x0b, 0x7f, 0xd0, 0x85, 0x60, 0x0c, 0xbe, 0x3d, 0xed, 0x80, 0x4d, 0x08,
    0x65, 0xd2, 0x6f, 0x9f, 0xe9, 0xad, 0xed, 0x37, 0x2a, 0x0b, 0xab, 0x00, 0xd1, 0x05, 0x2e, 0x18,
    0x1f, 0xe9, 0x5b, 0x41, 0xd0, 0x8e, 0x81, 0xd4, 0x46, 0xe4, 0x9a, 0x74, 0xe3, 0xcf, 0xce, 0x38,
    0xb7, 0x36, 0x39, 0x5c, 0x5b, 0x57, 0xee, 0x37, 0x1c, 0x5d, 0x3c, 0x6d, 0x5c, 0x34, 0x30, 0x66,
    0x36, 0x9c, 0x5a, 0xff, 0x61, 0x7c, 0xd4, 0x7f, 0x57, 0x79, 0x81, 0xcc, 0xb6, 0xc8, 0x93, 0xdf,
    0xe6, 0x40, 0x50, 0x75, 0xfc, 0xb4, 0x15, 0x07, 0xde, 0x7f, 0x9b, 0xfd, 0xa8, 0x60, 0x79, 0x1f,
    0x4f, 0x89, 0xea, 0x4c, 0x85, 0xf2, 0xd1, 0x6e, 0xdc, 0xf3, 0xfa, 0xad, 0x2d, 0x12, 0xa3, 0xe3,
    0x3b, 0x1a, 0x3b, 0x50, 0x94, 0x6d, 0x69, 0x90, 0xb8, 0x9a, 0x50, 0xc9, 0x7d, 0x32, 0x12, 0x29
};

static uint8_t de_xor(uint8_t *in_out, uint32_t len)
{
    uint8_t ret = 0;
    len /= 4;
    while (len) {
        uint8_t xor = xortab2[xortab[in_out[0]]];
        in_out[1] ^= xor;
        in_out[2] ^= xor;
        in_out[3] = ret = in_out[3] ^ xor;
        in_out += 4;
        len--;
    }
    return ret;
}

static void handle_ep1out(void)
{
    uint32_t magic_usbc = REG32(USB_FIFO1DATA);
    if (magic_usbc != USBS_REQ_MAGIC) {
        // BROM ADFU just hung here till watchdog reset
        REG8(USB_OUT1CS) = 0;
        send_cmd_response(2);
        return;
    }
    uint32_t tmp = REG32(USB_FIFO1DATA); // drop
    tmp = REG32(USB_FIFO1DATA); // drop
    tmp = REG32(USB_FIFO1DATA); // partial drop
    uint8_t cmd = tmp >> 24;
    if (cmd == 5) {
        uint32_t max_data_sz = highspeed_enabled ? 512 : 64;
        uint8_t *dst = (uint8_t *)REG32(USB_FIFO1DATA);
        uint32_t data_len = REG32(USB_FIFO1DATA);
        tmp = REG32(USB_FIFO1DATA);
        if ((tmp & 0x80) != 0) {
            REG8(USB_OUT1CS) = 0;
            send_cmd_response(2);
            return;
        }
        uint32_t data_sz = data_len;
        uint8_t *pos = dst;
        while (data_sz) {
            uint32_t chunk = data_sz;
            if (data_sz > max_data_sz)
                chunk = max_data_sz;

            REG8(USB_OUT1CS) = data_sz > max_data_sz ? 1 : 0;
            while ((REG8(USB_OUT1CS) & 2) != 0)
                ;

            data_sz -= chunk;

            while (chunk > 4) {
                tmp = REG32(USB_FIFO1DATA);
                pos[0] = tmp;
                pos[1] = tmp >> 8;
                pos[2] = tmp >> 16;
                pos[3] = tmp >> 24;
                chunk -= 4;
                pos += 4;
            }
            if (chunk) {
                tmp = REG32(USB_FIFO1DATA);
                while (chunk) {
                    pos[0] = tmp;
                    tmp >>= 8;
                    pos++;
                    chunk--;
                }
            }
        }
        de_shuffle((uint32_t *)dst, data_len);
        tmp = de_xor(dst, data_len);
        REG8(USB_OUT1CS) = tmp;
        send_cmd_response(0);
    } else if (cmd == 0x10) {
        tmp = REG32(USB_FIFO1DATA);
        REG8(USB_OUT1CS) = 0;
        send_cmd_response(0);

        kernel_entry = (kernel_entry_fp)tmp;
        init_step2();
    } else if (cmd == 0xcc) {
        REG8(USB_OUT1CS) = 0;
        REG32(USB_FIFO2DATA) = 0x44414300;
#if SOC_FAMILY(SOC_VERSION) == SOC_FAMILY_ATJ227x
        REG32(USB_FIFO2DATA) = 0x50445546;
        REG32(USB_FIFO2DATA) = 0x00004213;
        REG32(USB_FIFO2DATA) = 0x00000000;
#elif SOC_VERSION == ATJ2259C
        REG32(USB_FIFO2DATA) = 0xFE445546;
        REG32(USB_FIFO2DATA) = 0x07FE4202;
        REG32(USB_FIFO2DATA) = 0x00000042;
#endif
        REG32(USB_FIFO2DATA) = 0x0000;

        REG8(USB_IN2BCL) = 18; // data len ?
        REG8(USB_IN2BCH) = 0;
        REG8(USB_IN2CS) = 18;  // data len ?

        do {
            tmp = REG8(USB_IN2CS);
        } while ((tmp & 2) != 0);
        send_cmd_response(0);
    } else {
        REG8(USB_OUT1CS) = tmp; // ??
        send_cmd_response(2);
    }
}

static void usb_poll_ep0_events(void)
{
    if ((REG8(USB_USBIRQ) & 0x31) == 0)
        return;

    uint8_t event = REG8(USB_IVECT);

    switch (event) {
        case UIV_USBRESET:
            REG8(USB_USBEIRQ)  = USBEIRQ_DEFAULT;
            REG8(USB_USBIRQ) = 0x10; // clears IRQ flag
            highspeed_enabled = 0;
            active_configuration = 0;
            current_device_status = 0;
            current_iface_status = 0;
            alternative_interface = 0;
            endpoint_01_enabled = 0;
            endpoint_82_enabled = 0;
#if SOC_VERSION == ATJ2259C
            REG8(USB_VDCTRL) |= 0x80; // assuming it disables HS (enables FS)
            phy_reg_write(0x0b, 0xe7);
            phy_reg_write(0x1f, 0xe7);
            usbreset_event_no++;
            if (usbreset_event_no > 3)
                usbreset_event_no = 0;
#elif SOC_FAMILY(SOC_VERSION) == SOC_FAMILY_ATJ227x
            if ((REG8(USB_BKDOOR) & 0x80) == 0) {
                usbreset_event_no++;
                if (usbreset_event_no > 2) {
                    REG8(USB_USBCS) = 0x40;
                    REG8(USB_BKDOOR) |= 0x80; // assuming it disables HS (enables FS)
                }
            }
#endif
            break;

        case UIV_HSPEED:
            REG8(USB_USBEIRQ)  = USBEIRQ_DEFAULT;
            REG8(USB_USBIRQ) = 0x20; // clears IRQ flag
#if SOC_VERSION == 2259
            REG8(USB_VDCTRL) &= 0x7f; // assuming it enables HS on PHY
#elif SOC_VERSION == 2273
            REG8(USB_BKDOOR) &= 0x7f; // assuming it enables HS on PHY
#endif
            highspeed_enabled = 1;
            break;

        case UIV_SUDAV:
            REG8(USB_USBEIRQ)  = USBEIRQ_DEFAULT;
            REG8(USB_USBIRQ) = 0x01; // clears IRQ flag

            handle_sudav();
            break;
    }
}

static void usb_poll_ep1_events(void)
{
    if ((REG8(USB_OUTXIRQ) & (1 << 1)) == 0)
        return;

    uint8_t event = REG8(USB_IVECT);

    if (event == UIV_EP1OUT) {
        handle_ep1out();
    }
}

static int usb_poll_otg_events(void)
{
#if SOC_VERSION == ATJ2259C
    if ((REG8(USB_OTGIRQ) & 0x01) != 0) {
        uint8_t event = REG8(USB_IVECT);
        REG8(USB_USBEIRQ) = USBEIRQ_DEFAULT;
        REG8(USB_OTGIRQ) = 1;
        if (event == UIV_OTGIRQ) {
            return 1;
        }
    }
#endif

#if SOC_FAMILY(SOC_VERSION) == SOC_FAMILY_ATJ227x
# if SOC_VERSION == ATJ2273S
#  define BIT_TO_WAIT 0x20000000
# else
#  define BIT_TO_WAIT 0x8000
# endif
    if ((REG32(USB_PDR0) & BIT_TO_WAIT) == 0)
        return 1;
#endif

    return 0;
}

static void usb_init()
{
    usbreset_event_no = 0;
    highspeed_enabled = 0;
    active_configuration = 0;
    current_device_status = 0;
    current_iface_status = 0;
    alternative_interface = 0;
    endpoint_01_enabled = 0;
    endpoint_82_enabled = 0;

#if SOC_VERSION == ATJ2273C
    REG32(USB_PDR1) = (REG32(USB_PDR1) & 0xffffffe0) | 0xf;
#endif
#if SOC_FAMILY(SOC_VERSION) == SOC_FAMILY_ATJ227x
    REG32(CMU_DEVCLKEN) |= BIT(13); // USB
    REG32(CMU_DEVCLKEN) |= BIT(27); // OTG
    REG32(CMU_REG_7C) = 1;
    delay(4096);
    REG32(CMU_DEVRST) &= ~(BIT(9) | BIT(14)); // USB & OTG
    delay(16);
    REG32(CMU_DEVRST) |= BIT(9) | BIT(14); // USB & OTG
#endif

#if SOC_VERSION == ATJ2259C
    REG32(CMU_DEVCLKEN) |= BIT(13); // USB
    REG32(CMU_DEVCLKEN) |= BIT(27); // OTG
    delay(100);
    REG32(CMU_DEVRST) &= ~BIT(9); // USB & OTG
    delay(16);
    REG32(CMU_DEVRST) |= BIT(9); // USB & OTG
#endif

    // wait to become USB operational
    while ((REG32(USB_USBERESET) & 1) != 0)
        delay(1);

#if SOC_FAMILY(SOC_VERSION) == SOC_FAMILY_ATJ227x
    REG8(USB_BKDOOR) |= 0x10;
#endif

    REG8(USB_USBCS) = 0x40;

    /* setup interrupts here, if needed */

#if SOC_FAMILY(SOC_VERSION) == SOC_FAMILY_ATJ227x
# if SOC_VERSION == ATJ2273S
#  define BIT_TO_WAIT 0x20000000
# else
#  define BIT_TO_WAIT 0x8000
# endif
    REG32(USB_PDR0) &= 0xfcffffff;
    REG32(USB_PDR0) |= 0x2f;
    delay(12000);

    REG32(USB_PDR0) |= 0x10000000;
    while ((REG32(USB_PDR0) & BIT_TO_WAIT) == 0)
        delay(1);
#endif

#if SOC_VERSION == ATJ2259C
    while ((REG8(USB_OTGSTATUS) & 0x44) != 0x44)
        delay(1);
#endif

#if SOC_VERSION == ATJ2273C
    phy_reg_write(0x0b, 0xe7);
    phy_reg_write(0x0f, 0xe7);
    phy_reg_write(0x3b, 0xe2);
#endif

#if SOC_VERSION == ATJ2273C
    REG32(USB_PDR0) |= 0x3000000;
    REG8(USB_USBIRQ) = 0x31; // SUDAV URES HS
    REG8(USB_USBIEN) = 0x31; // SUDAV URES HS
    REG8(USB_USBEIRQ) = 0x88; // WUIRQEN and ???
#endif

#if SOC_VERSION == ATJ2273S
    REG32(USB_PDR0) |= 0x3000000;
    REG8(USB_OTGIRQ) = 0x01;
    REG8(USB_OTGIEN) = 0x01;
    REG8(USB_USBIRQ) = 0x31; // SUDAV URES HS
    REG8(USB_USBIEN) = 0x31; // SUDAV URES HS
    REG8(USB_USBEIRQ) = 0x88; // WUIRQEN and ???
#endif

#if SOC_VERSION == ATJ2259C
    REG8(USB_OTGIRQ) = 0x01;
    REG8(USB_OTGIEN) = 0x01;
    REG8(USB_USBIRQ) = 0x31;  // SUDAV URES HS
    REG8(USB_USBIEN) = 0x31;  // SUDAV URES HS
    REG8(USB_USBEIRQ) = 0x10; // USBEIRQ_USBIRQ (clear irq)
    REG8(USB_USBEIRQ) = 0x50; // USBEIRQ_USBIRQEN (enable irq)
#endif

    // enable interrupts here, if needed

    REG8(USB_USBCS) = 0;
}

int main(void)
{
    PMU_init(&pmu_overclock_config);
    CMU_init(&cmu_overclock_config);
    CMU_gate_unneeded();
    UART1_setup(115200);

    UART1_puts("PMU,CMU,UART OK, if you see that\r\n");

    delay(2048);

    init_step1();

    usb_init();

    while (1) {
        usb_poll_ep0_events();
        usb_poll_ep1_events();
        if (usb_poll_otg_events() && usbreset_event_no > 2)
            break;
    }

    UART1_puts("Going back to ADFU\r\n");
    /* let's take some time finishing UART transfer */
    delay(20000);

    BROM_enter_ADFU();
    return 0;
}
