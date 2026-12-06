#include <stdint.h>
#include <stddef.h>

#include "timer.h"
#include "pmu.h"
#include "cmu.h"
#include "uart.h"
#include "dram.h"
#include "brom.h"

#if SOC_VERSION != ATJ2273S
#error "Not supported"
#endif

typedef struct panel_operation {
#define SENTINEL 0
#define CMD16 1
#define DATA16 2
#define DELAY_MS 3
    uint32_t type;
    uint32_t data;
} panel_operation_t;


static const panel_operation_t nt35510_init_seq[] = {
#include "nt35510_init.inc"
    {SENTINEL, 0}
};

static void slcd_send_addr16(uint16_t addr)
{
    uint32_t con = REG32(LCD_CPUCON);
    con &= ~BIT(10); // RS low
    con &= ~(BIT(9) | BIT(8));
    REG32(LCD_CPUCOM) = addr >> 8;
    REG32(LCD_CPUCON) = con | BIT(0);
    while (REG32(LCD_CPUCON) & BIT(0))
        ;

    REG32(LCD_CPUCOM) = addr & 0xff;
    REG32(LCD_CPUCON) = con | BIT(0);
    while (REG32(LCD_CPUCON) & BIT(0))
        ;
}

static void slcd_send_data16(uint16_t data)
{
    uint32_t con = REG32(LCD_CPUCON);
    con |= BIT(10); // RS high
    con &= ~(BIT(9) | BIT(8));
    REG32(LCD_CPUCOM) = data >> 8;
    REG32(LCD_CPUCON) = con | BIT(0);
    while (REG32(LCD_CPUCON) & BIT(0))
        ;

    REG32(LCD_CPUCOM) = data & 0xff;
    REG32(LCD_CPUCON) = con | BIT(0);
    while (REG32(LCD_CPUCON) & BIT(0))
        ;
}

static void nt35510_init(void)
{
    int i = 0;
    int stop = 0;

    while (!stop) {
        const panel_operation_t *cur = &nt35510_init_seq[i];
        switch (cur->type) {
        case DELAY_MS:
            delay_us(cur->data * 1000);
            break;
        case CMD16:
            slcd_send_addr16(cur->data);
            break;
        case DATA16:
            slcd_send_data16(cur->data);
            break;
        case SENTINEL:
        default:
            stop = 1;
            break;
        }
        i++;
    }
}

uint16_t * const DRAM_start   = (uint16_t *)(uintptr_t)0xa0000000;
uint16_t * const framebuffer = DRAM_start;

static void draw_image(int w, int h)
{
    const uint16_t color0 = 0x0000;
    const uint16_t color1 = 0xffff;
    const uint16_t color2 = 0xf800;
    const uint16_t color3 = 0x001f;

#if 0
    // fill the screen by 8x8 pixels chess-board like pattern
    uint16_t *fb = framebuffer;
    for (int y = 0; y < h; y++) {
        for (int x = 0; x < w; x++) {
            if ((y ^ x) & 8) {
                *fb++ = color1;
            } else {
                *fb++ = color0;
            }
        }
    }

    fb = framebuffer;
    for (int y = 0; y < h; y++) {
        for (int x = 0; x < w; x++) {
            if ((y ^ x) & 8) {
                *fb++ = color2;
            } else {
                *fb++ = color2;
            }
        }
    }
#endif

    // draw one diagonal line
    for (int i = 0; i < h * w; i++) {
        framebuffer[i] = color0;
    }
    for (int i = 0; i < h; i++) {
        framebuffer[i+w*i] = color1;
    }

#if 0
    // draw one diagonal line by another color
    for (int i = 0; i < h * w; i++) {
        framebuffer[i] = color1;
    }
    for (int i = 0; i < h; i++) {
        framebuffer[i+w*i] = color3;
    }
#endif
}

static void DE_init(uint32_t width, uint32_t height)
{
    REG32(CMU_LCDPLL) = 4;
    delay_us(5000);
    REG32(CMU_DECLK) = 1; // 150/2 = 75MHz

    REG32(DE_ENABLE) = 0;
    REG32(CMU_DEVRST) &= ~(BIT(31) | BIT(12));
    delay(10);
    REG32(CMU_DEVRST) |= BIT(31) | BIT(12);
    delay_us(5);

    REG32(DE_IF_CON) = 0x005;
    REG32(DE_SIZE) = (height << 16) | width;

    REG32(DE_ENABLE) = 0;

    REG32(DE_PLANE0_SIZE) = (height << 16) | width;
    REG32(DE_PLANE0_POS) = (0 << 16) | 0;
    REG32(DE_PLANE0_CFG) = (4 << 16) | 0;
    REG32(DE_PLANE0_STRD) = width / 2;

    REG32(DE_REG_80) = 0;
    REG32(DE_REG_84) = 0;
    REG32(DE_REG_88) = 0x15;
    REG32(DE_STAT) = 0xffffff;

    REG32(DE_LCD_CTL) = 0x1;
}

static void DE_set_fb_plane(void *plane)
{
    REG32(DE_PLANE0_BA) = (uint32_t)plane;
#if 0
    REG32(DE_PLANE1_BA) = (uint32_t)plane2;
    REG32(DE_PLANE2_BA) = (uint32_t)plane3;
    REG32(DE_OVL_BA0)   = (uint32_t)plane4;
#endif
}

static void DE_start(void)
{
  REG32(DE_ENABLE) = /*0x31*/0xff;
}

extern void target_flush_caches(void);

static void dump_lcd_regs(void)
{
    UART1_puts("LCD_CTRL0: ");
    UART1_put_hex32(REG32(LCD_CTRL0));
    UART1_puts("\r\n");

    UART1_puts("LCD_STATUS: ");
    UART1_put_hex32(REG32(LCD_STATUS));
    UART1_puts("\r\n");

    UART1_puts("LCD_CPUCON: ");
    UART1_put_hex32(REG32(LCD_CPUCON));
    UART1_puts("\r\n");

    UART1_puts("LCD_CPUCOM: ");
    UART1_put_hex32(REG32(LCD_CPUCOM));
    UART1_puts("\r\n");
}

int main(void)
{
    PMU_init(&pmu_default_config);
    CMU_init(&cmu_default_config);
    CMU_gate_unneeded();
    UART1_setup(115200);

    UART1_puts("PMU,CMU,UART OK, if you see that\r\n");

    dram_init(180); // 168 default, 204 seems max stable, 216(last preset) not works

    target_flush_caches();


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

    UART1_puts("Backlight - done\r\n");
    /* LCD Pixel clock setup */
    // CMU_LCDCLK[4:0]
    // 0 - divisor = 1
    // 1 - /2
    // 2 - /3
    // SLCD works well on 78MHz clock (98fps)
    //      79.5 seems working
    //      doesn't work on 81MHz
    // Minimal freq for 60 fps is 48MHz
    REG32(CMU_LCDCLK)  = 0x2; //150/3

    /* set pins to LCD function, increase drive strength */
    // LCD_D0..D3 mux (SD0DL = 0b11)
    // LCD_D4..D7 have no multifunc
    // LCD_D8..D11 (LCDDHL = 0b0, LCDBT = 0b0)
    // LCD_D12..D15 (LCDDHL = 0b0, BTLCD = 0b1, LCDBT = 0b0)
    // LCD_LDE (LCDDHL = 0b0, LCDBT = 0b0)
    // LCD_HSYNC, LCD_VSYNC, LCD_DCLK (LCDDHL = 0b0)
    REG32(MFP_CTL1) = (REG32(MFP_CTL1) & ~BIT(20)) | BIT(31); // LCDBT = 0b0
    REG32(MFP_CTL0) = (REG32(MFP_CTL0) & ~(BIT(31) | BIT(30))) | (3 << 22) | BIT(19);
    REG32(PAD_DRV1) |= 0x03c00000;

    /* LCD controller setup */
    REG32(CMU_DEVCLKEN) |= BIT(3);
    REG32(CMU_DEVCLKEN) |= BIT(2) | BIT(12);
    delay(1000);

    REG32(CMU_DEVRST) &= ~BIT(28);
    delay(5);
    REG32(CMU_DEVRST) |= BIT(28);
    delay(5);

    /* LCD configure for 800x480 */
    const int width = 800;
    const int height = 480;
    REG32(LCD_SIZE)    = ((height - 1) << 16) | (width - 1);
    REG32(LCD_COLOR)   = 0xff;
    //REG32(LCD_TIMING0) = 0xf0;
    REG32(LCD_CTRL0) &= 0xfff8ff3f;
    REG32(LCD_CTRL0) |= (0b1  << 31)              // CPU interface selection
                     | (0b000 << 16)              // I/F 16-bit parallel RGB565 (not relevant in CPU mode)
                     | (0b000 << 13)              // CC_ODD=RGB - seems not working
                     | (0b000 << 10)              // CC_EVEN=RGB - seems not working
                     | (0b00  <<  8)              // PAD=no (not relevant in CPU mode)
                     | (0b10  <<  6)              // VOM=from DE
                     | (0b0   <<  5)              // reserved
                     | (0b000 <<  2)              // DF=RGB565
                     | (0b0   <<  1)              // PS=normal sequence
                     | (0b1   <<  0)              // EN=1 (enable LCD)
    ;
    REG32(LCD_CPUCON) &= 0xffffff8f;
    REG32(LCD_CPUCON) |= 0x20;
#if 0
    REG32(LCD_CPUCON) = (0b0 << 10)    // RS low
                       | (0b00 << 8)   // select command mode
                       | (0b010 << 4)  // RGB565 2x8 data format
    ;
#endif

    UART1_puts("LCD init - done\r\n");

    /* Panel reset GPIOA27 */
    REG32(GPIO_ADAT) |= BIT(27);
    REG32(GPIO_AINEN) &= ~BIT(27);
    REG32(GPIO_AOUTEN) |= BIT(27);
    REG32(GPIO_ADAT) &= ~BIT(27);
    delay_us(1000);
    REG32(GPIO_ADAT) |= BIT(27);
    delay_us(120*1000);

    UART1_puts("Panel reset - done\r\n");
    /* NT35510 init */
    nt35510_init();

    UART1_puts("Panel init - done\r\n");
    /* start writing the data */
    slcd_send_addr16(0x2c00);

    /* DE controller setup */
    draw_image(width, height);

    REG32(CMU_DEVCLKEN) |= BIT(2) | BIT(12);

    DE_init(width, height);
    DE_set_fb_plane(framebuffer);
    DE_start();

    UART1_puts("DE regs:\r\n");
    for (int i = 0; i < 0x130; i += 4) {
        UART1_put_hex8(i);
        UART1_puts(": ");
        UART1_put_hex32(REG32(DE_BASE+i));
        UART1_puts("\r\n");
    }

    // re-color the line in red on each frame
    for (int i = 0; i < 480; i++) {
        REG32(LCD_CPUCON) = 0x621;
        delay_us(/*16*1000+810*/20*1000);
        framebuffer[800*i+i] = 0xf800;
    }


    UART1_puts("Going back to ADFU\r\n");
    /* let's take some time finishing UART transfer */
    delay(20000);

    BROM_enter_ADFU();
    return 0;
}
