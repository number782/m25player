#include <stdint.h>
#include <stddef.h>

#include "timer.h"
#include "pmu.h"
#include "cmu.h"
#include "uart.h"
#include "dram.h"
#include "brom.h"

#define INACTIVE_KSOUT_IS_INPUT 1
#define MATRIX_KEYPAD_INVERT_LEVELS 0

// RZX-46:
// KEY hardware isn't used because it has low performance (long delays)
// instead emulating matrix keypad via GPIOs
// KSOUT1  GPIOA13 (RIGHT, DOWN, A, B,)
// KSOUT0  GPIOA12 (LEFT, UP, X, Y)
// KSIN6   GPIOB20 (X,B) no pull
// KSIN3   GPIOA11 (LEFT,RIGHT) no pull
// KSIN2   GPIOA10 (UP,DOWN) no pull
// KSIN1   GPIOA9  (Y,A) no pull

// KSIN0   GPIOA8  START active low
//         GPIOB26 Vol- active low
// SIRQ0   GPIOA31 Vol+ active low
//         GPIOA26 HP detect (active low) and Speaker enable (active high)

// DRVVBUS GPIOA15 controls red LED
//         GPIOB26 as output powers device off if it runs from battery
//         not sure if it expected behavior, and how to make it work well.

// Four keys are implemented as lradc-keys they are Left/Right
// shoulders, Select and Power buttons connected to REMADC, unfortunately they
// Are connected in sequence, so only one of them are recognizable at a time.
// Measurements are following:
// - 2 or less - Power button pressed
// - ~20       - Left shoulder
// - ~41       - Right shoulder
// - ~54       - Select
// - ~62 or above - no one pressed
// so the fillowing thresholds can be picked for reliable detection:
// Power:     0..12 aka < 13
// Left sh:  13..30 aka < 31
// Right sh: 31..46 aka < 47
// Select:   47..60 aka < 61
// No one:   61..63 aka rest of inputs

// TODO
// Didn't found yet:
// - TV-Out detect

// TODO
// Analog joystick analog signal is routed to touch panel inputs
// datasheet doesn't describe touch panel inputs and it's registers.
// However, DS for ATJ227x describes it, hoping it shall be the same
// but there's no proper description for clock&reset for TP unit.

// BLUE LED seems uncontrollable and it is powered by VCC line. TODO get proof.



// X20 Mini:
//
// KSOUT1  GPIOB31 (Right, Down, Y, X)
// KSOUT0  GPIOB30 (Left, Up, B, A)
// KSIN3   GPIOB29 (Left, Right)
// KSIN2   GPIOB28 (Up, Down)
// KSIN1   GPIOB27 (B, Y)
// KSIN0   GPIOB26 (A, X)
//
// REMADC keys:
// 0x1a - Vol+
// 0x21 - Vol-
// 0x0c - Select
// 0x32 - Left shoulder
// 0x00 - Right shoulder
//
// potential combos:
// 0x13 - Vol+ & Vol-
// 0x0a - Sel & Vol-
//
// Analog joystick connected in parallel to d-pad
//
// BTN START is On/Off button (holy shit)



// X12:
// KSOUT1  GPIOB31 (Right, Down, X, A)
// KSOUT0  GPIOB30 (Left, Up, B, Y)
// KSIN3   GPIOB29 (Left, Right)
// KSIN2   GPIOB28 (Up, Down)
// KSIN1   GPIOB27 (B, X)
// KSIN0   GPIOB26 (Y, A)
//
// REMADC keys:
// 0x1f - Esc
// 0x31 - Vol+
// 0x37 - Vol-
// 0x0c - Select
// 0x19 - Start
// 0x06 - Left shoulder
// 0x26 - Right shoulder
//
// potential combos:
// 0x09 - Select+Start (may interfere with Esc+Select)
// 0x0a - Esc+Select (may interfere with Select+Start && Esc+Start)
// 0x12 - Esc+Start (may interfere with Esc+Select)
//
// Analog joysticks connected in parallel to d-pad
// On/Off is On/Off

struct key_print {
    const char* pressed;
    const char* released;
};

#if SOC_VERSION == ATJ2259C /* RZX-46 */

static void activate_all_ksin(void)
{
    // Since there's no pull resistors we have to
    // clear any floating charge first
    REG32(GPIO_ADAT) &= ~(BIT(9) | BIT(10) | BIT(11));
    REG32(GPIO_BDAT) &= ~BIT(20);
    REG32(GPIO_AOUTEN) |= BIT(9) | BIT(10) | BIT(11);
    REG32(GPIO_BOUTEN) |= BIT(20);

    REG32(GPIO_AINEN) |= BIT(9) | BIT(10) | BIT(11);
    REG32(GPIO_BINEN) |= BIT(20);
    REG32(GPIO_AOUTEN) &= ~(BIT(9) | BIT(10) | BIT(11));
    REG32(GPIO_BOUTEN) &= ~BIT(20);
}

static uint32_t read_all_ksin(void)
{
    uint32_t ret = (REG32(GPIO_BDAT) & BIT(20)) >> (20 - 3);
    ret |= (REG32(GPIO_ADAT) & (BIT(9) | BIT(10) | BIT(11))) >> 9;
    return ret;
}

static void deactivate_all_ksout(void)
{
    REG32(GPIO_AOUTEN) &= ~(BIT(12) | BIT(13));
    REG32(GPIO_BOUTEN) &= ~BIT(22);

    REG32(GPIO_AINEN) |= BIT(12) | BIT(13);
    REG32(GPIO_BINEN) |= BIT(22);
}

static void activate_ksout0(void)
{
    deactivate_all_ksout();
    activate_all_ksin();
    REG32(GPIO_AINEN) &= ~BIT(12);
    REG32(GPIO_ADAT) |= BIT(12);
    REG32(GPIO_AOUTEN) |= BIT(12);
}

static void activate_ksout1(void)
{
    deactivate_all_ksout();
    activate_all_ksin();
    REG32(GPIO_AINEN) &= ~BIT(13);
    REG32(GPIO_ADAT) |= BIT(13);
    REG32(GPIO_AOUTEN) |= BIT(13);
}

static void init_gpio_keys(void)
{
    REG32(GPIO_AOUTEN) &= ~(BIT(8) | BIT(26) | BIT(31)); // Start & Vol+ & HP det
    REG32(GPIO_BOUTEN) &= ~BIT(26); // Vol-
    REG32(GPIO_AINEN) |= BIT(8) | BIT(26) | BIT(31);
    REG32(GPIO_BINEN) |= BIT(26);
}

static uint32_t read_gpio_keys(void)
{
    uint32_t ret = 0;
    ret |= ((REG32(GPIO_ADAT) & BIT(8)) >> 8);
    ret |= (REG32(GPIO_BDAT) & BIT(26)) >> (26 - 1);
    ret |= ((REG32(GPIO_ADAT) & BIT(31)) >> (31 - 2));
    ret |= ((REG32(GPIO_ADAT) & BIT(26)) >> (26 - 3));
    return ret ^ 0x0fu; // all active low
}

static void init_remadc_keys(void)
{
    REG32(PMU_LRADC) = (REG32(PMU_LRADC) & 0xffff) | BIT(30) | (0x01 << 28);
    REG32(PMU_CTL) |= BIT(12);
    while (((REG32(PMU_LRADC) >> 22) & 0x3f) ==0)
        ;
}

static uint32_t read_remadc_keys(void)
{
    uint32_t adc = (REG32(PMU_LRADC) >> 22) & 0x3f;
    if (adc <= 12) {
        return 0x01; // Power
    } else if (adc <= 30) {
        return 0x02; // Lsh
    } else if (adc <= 46) {
        return 0x04; // Rsh
    } else if (adc <= 60) {
        return 0x08; // Select
    } else {
        return 0;
    }
}

static const struct key_print keystr[] = {
    { "Y ", "  " },
    { "U", " " },
    { "L", " " },
    { "X", " " },
    { "A", " " },
    { "D", " " },
    { "R ", "  " },
    { "B", " " },
    { "Start ", "      " },
    { "Vol- ", "     " },
    { "Vol+ ", "     " },
    { "HP ", "   " },
    { "Power ", "      " },
    { "Lsh ", "    " },
    { "Rsh ", "    " },
    { "Select ", "       " },
};
static const int print_order[] = {
    1, 5, 2, 6,
    4, 7, 3, 0,
    8, 15, 9, 10,
    13, 14, 12, 11,
    -1
};

#endif

#if SOC_FAMILY(SOC_VERSION) == SOC_FAMILY_ATJ227x
static void activate_all_ksin(void)
{
    // Since there's no pull resistors we have to
    // clear any floating charge first
#if MATRIX_KEYPAD_INVERT_LEVELS == 1
    REG32(GPIO_BDAT) |= (BIT(26) | BIT(27) | BIT(28) | BIT(29));
#else
    REG32(GPIO_BDAT) &= ~(BIT(26) | BIT(27) | BIT(28) | BIT(29));
#endif
    REG32(GPIO_BOUTEN) |= BIT(26) | BIT(27) | BIT(28) | BIT(29);

    REG32(GPIO_BINEN) |= BIT(26) | BIT(27) | BIT(28) | BIT(29);
    REG32(GPIO_BOUTEN) &= ~(BIT(26) | BIT(27) | BIT(28) | BIT(29));
}

static uint32_t read_all_ksin(void)
{
#if MATRIX_KEYPAD_INVERT_LEVELS == 1
    return ((REG32(GPIO_BDAT) >> 26) & 0x0f) ^ 0x0f;
#else
    return (REG32(GPIO_BDAT) >> 26) & 0x0f;
#endif
}

static void deactivate_all_ksout(void)
{
#if INACTIVE_KSOUT_IS_INPUT == 1
    REG32(GPIO_BINEN) |= BIT(30) | BIT(31);
    REG32(GPIO_BOUTEN) &= ~(BIT(30) | BIT(31));
#else
#if MATRIX_KEYPAD_INVERT_LEVELS == 1
    REG32(GPIO_BDAT) |= (BIT(30) | BIT(31));
#else
    REG32(GPIO_BDAT) &= ~(BIT(30) | BIT(31));
#endif
#endif
}

static void activate_ksout0(void)
{
    deactivate_all_ksout();
    activate_all_ksin();
#if INACTIVE_KSOUT_IS_INPUT == 1
    REG32(GPIO_BINEN) &= ~BIT(30);
    REG32(GPIO_BDAT) |= BIT(30);
    REG32(GPIO_BOUTEN) |= BIT(30);
#else
#if MATRIX_KEYPAD_INVERT_LEVELS == 1
    REG32(GPIO_BDAT) &= ~BIT(30);
#else
    REG32(GPIO_BDAT) |= BIT(30);
#endif
#endif
}

static void activate_ksout1(void)
{
    deactivate_all_ksout();
    activate_all_ksin();
#if INACTIVE_KSOUT_IS_INPUT == 1
    REG32(GPIO_BINEN) &= ~BIT(31);
    REG32(GPIO_BDAT) |= BIT(31);
    REG32(GPIO_BOUTEN) |= BIT(31);
#else
#if MATRIX_KEYPAD_INVERT_LEVELS == 1
    REG32(GPIO_BDAT) &= ~BIT(31);
#else
    REG32(GPIO_BDAT) |= BIT(31);
#endif
#endif
}

static void init_gpio_keys(void)
{
/* HACK: used for matrix keys init */
#if INACTIVE_KSOUT_IS_INPUT != 1
    REG32(GPIO_BINEN) &= ~(BIT(30) | BIT(31));
#if MATRIX_KEYPAD_INVERT_LEVELS == 1
    REG32(GPIO_BDAT)  |= (BIT(30) | BIT(31));
#else
    REG32(GPIO_BDAT)  &= ~(BIT(30) | BIT(31));
#endif
    REG32(GPIO_BOUTEN) |= BIT(30) | BIT(31);
#endif
}

static uint32_t read_gpio_keys(void)
{
    return 0;
}

static void init_remadc_keys(void)
{
    REG32(PMU_CTL2) |= BIT(20);
    while (((REG32(PMU_BDG_CTL) >> 18) & 0x3f) == 0)
        ;
}

#if SOC_VERSION == ATJ2273S /* X20 mini */

static uint32_t read_remadc_keys(void)
{
    uint32_t adc = (REG32(PMU_BDG_CTL) >> 18) & 0x3f;

    if (adc < 2) {
        return 1 << 3;  // R.Sh
    } else if (adc >= 11 && adc <= 14) {
        return 1 << 4; // Sel
    } else if (adc >= 24 && adc <= 28) {
        return 1 << 1; // Vol+
    } else if (adc >= 31 && adc <= 35) {
        return 1 << 0; // Vol-
    } else if (adc >= 48 && adc <= 52) {
        return 1 << 2; // L.Sh
    } else if (adc >= 60) {
        return 0; // no keys pressed
    } else {
        // combos
        if (adc == 10)
            return (1 << 0) | (1 << 4); // Select & Vol-
        if (adc == 19)
            return (1 << 0) | (1 << 1); // Vol+ & Vol-
        return 0;
    }
}

static const struct key_print keystr[] = {
    { "A", " " },
    { "B", " " },
    { "U", " " },
    { "L", " " },
    { "X", " " },
    { "Y ", "  " },
    { "D", " " },
    { "R ", "  " },
    { "", "" },
    { "", "" },
    { "", "" },
    { "", "" },
    { "Vol- ", "     " },
    { "Vol+ ", "     " },
    { "Lsh ", "    " },
    { "Rsh ", "    " },
    { "Select ", "       " },
};
static const int print_order[] = {
    2, 6, 3, 7,
    0, 1, 4, 5,
    12, 13, 14, 15, 16,
    -1
};

#elif SOC_VERSION == ATJ2273C /* X12 */

static uint32_t read_remadc_keys(void)
{
    uint32_t adc = (REG32(PMU_BDG_CTL) >> 18) & 0x3f;

    if (adc >= 4 && adc <= 7) {
        return 1 << 0; // L.Sh
    } else if (adc >= 11 && adc <= 14) {
        return 1 << 1; // Select
    } else if (adc >= 23 && adc <= 27) {
        return 1 << 2; // Start
    } else if (adc >= 29 && adc <= 33) {
        return 1 << 3; // Esc
    } else if (adc >= 36 && adc <= 40) {
        return 1 << 4; // R.Sh
    } else if (adc >= 47 && adc <= 51) {
        return 1 << 5; // Vol+
    } else if (adc >= 53 && adc <= 57) {
        return 1 << 6; // Vol-
    } else if (adc >= 60) {
        return 0; // no keys pressed
    } else {
        // combos
        if (adc == 9)
            return (1 << 1) | (1 << 2); // Sel+Start
        if (adc == 10)
            return (1 << 1) | (1 << 3); // Sel+Esc
        if (adc == 18)
            return (1 << 2) | (1 << 3); // Start+Esc
        return 0;
    }
}

static const struct key_print keystr[] = {
    { "Y ", "  " },
    { "B", " " },
    { "U", " " },
    { "L", " " },
    { "A", " " },
    { "X", " " },
    { "D", " " },
    { "R ", "  " },
    { "", "" },
    { "", "" },
    { "", "" },
    { "", "" },
    { "Lsh ", "    " },
    { "Select ", "       " },
    { "Start ", "      " },
    { "Esc ", "    " },
    { "Rsh ", "    " },
    { "Vol- ", "     " },
    { "Vol+ ", "     " },
};
static const int print_order[] = {
    2, 6, 3, 7,
    4, 1, 5, 0,
    13, 14, 15, 12, 16, 17, 18,
    -1
};

#endif

#endif

static void print_keys_to_uart(uint32_t keys)
{
    for (int i = 0; print_order[i] >= 0; i++) {
        if (keys & BIT(print_order[i]))
            UART1_puts(keystr[print_order[i]].pressed);
        else
            UART1_puts(keystr[print_order[i]].released);
    }
    UART1_putc('\r');
}

static uint32_t read_matrix_keys(void)
{
    uint32_t ret = 0;
    activate_ksout0();
    delay_us(2);
    ret |= read_all_ksin();
    activate_ksout1();
    delay_us(2);
    ret |= read_all_ksin() << 4;
    deactivate_all_ksout();
    return ret;
}

static uint32_t read_all_keys(void)
{
    uint32_t ret = read_matrix_keys();

    ret |= read_gpio_keys() << 8;
    ret |= read_remadc_keys() << 12;
    return ret;
}

int main(void)
{
    REG32(RTC_WDCTL) = 0;
    PMU_init(&pmu_default_config);
    CMU_init(&cmu_default_config);
    CMU_gate_unneeded();
    UART1_setup(115200);

    UART1_puts("PMU,CMU,UART OK, if you see that\r\n");

    init_gpio_keys();
    init_remadc_keys();

    read_all_keys();
#if SOC_VERSION == ATJ2259C
    delay_us(750 * 1000); // HP det takes long time to stabilize
#endif

//#define DEBUG
#if defined(DEBUG)
    uint32_t prev_adc = 0;
    uint32_t prev_kp = 0;
    uint32_t old_onoff = 0;
    REG32(STANDBY_ONOFF_INT_CTL) = REG32(STANDBY_ONOFF_INT_CTL);
    for (;;) {
        uint32_t adc = (REG32(PMU_BDG_CTL) >> 18) & 0x3f;
        uint32_t kp = read_matrix_keys();
        uint32_t onoff_ctl = REG32(STANDBY_ONOFF_INT_CTL);
        if (adc != prev_adc || kp != prev_kp) {
            UART1_puts("A:");
            UART1_put_hex8(adc);
            UART1_puts(" M:");
            UART1_put_hex8(kp);
            UART1_puts(" O:");
            UART1_put_hex32(onoff_ctl);
            UART1_puts("\r");
        } else if (old_onoff != onoff_ctl) {
            UART1_puts("A:");
            UART1_put_hex8(adc);
            UART1_puts(" M:");
            UART1_put_hex8(kp);
            UART1_puts(" O:");
            UART1_put_hex32(onoff_ctl);
            UART1_puts("\r");
            delay_us(200 * 1000);
            REG32(STANDBY_ONOFF_INT_CTL) = REG32(STANDBY_ONOFF_INT_CTL);
            old_onoff ^= 1;
        } else {
            delay_us(200);
        }
        prev_adc = adc;
        prev_kp = kp;
    }
#else
    uint32_t prev_keys = ~0;
    for (;;) {
        uint32_t keys = read_all_keys();
        if (keys != prev_keys) {
            print_keys_to_uart(keys);
        } else {
            delay_us(200);
        }
        prev_keys = keys;
    }
#endif
    UART1_puts("Going back to ADFU\r\n");
    /* let's take some time finishing UART transfer */
    delay(20000);

    BROM_enter_ADFU();

    return 0;
}
