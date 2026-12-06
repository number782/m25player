#ifndef ATJ2273REGDEF_H
#define ATJ2273REGDEF_H

#include <stdint.h>
#include <stddef.h>

#define REG8(reg_addr)  (*((volatile uint8_t *)(reg_addr)))
#define REG16(reg_addr) (*((volatile uint16_t *)(reg_addr)))
#define REG32(reg_addr) (*((volatile uint32_t *)(reg_addr)))
#define BIT(x)          (1U << (x))

#define PMU_BASE              0xB0000000
#define PMU_CTL               PMU_BASE+0x0000 // bit10 is used by DDR init code, bits[5:0] enable smth or regulate voltage
/*
 * PMU_CTL[5:0] - regulates something enabled by bit 6 (likely absent on 2273 VCCOUT)
 * PMU_CTL[6]   - enables something for which regulator is the previous field (likely absent on 2273 VCCOUT)
 */
#define STANDBY_ONOFF_INT_CTL PMU_BASE+0x0008
#define STANDBY_ONOFF_CTL_WK  PMU_BASE+0x000C
#define PMU_VDD_CTL           PMU_BASE+0x0010 // set: 0x00ffff00 clear: 0x0, bit[14] cleared in iram2 init 4 cpu
#define PMU_REG_14            PMU_BASE+0x0014 // bits[14:7] - voltage (min 1.4V, step 0.0234375V, max 4.376V) shutoff.bin decides that V must be 3V0-3V18
/*
 * PMU_REG_14[7:0]   - always zero
 * PMU_REG_14[14:8]  - BATADC7 battery ADC voltage (0.7-2.2V has 1/2 internal divisor so actual voltage scale is 1.4-4.4V)
 * PMU_REG_14[15]    - value kept, meaning unknown
 * PMU_REG_14[22:16] - another ADC, always reports 0x7f (not VDD, not VCC_DDR)
 * PMU_REG_14[24:23] - values kept, meaning unknown
 * PMU_REG_14[26:25] - some field related to PMU_BDG_CTL[16]
 * PMU_REG_14[30:27] - values kept, meaning unknown might be ADC sampling frequency or averaging
 * PMU_REG_14[31]    - enable both REG14 ADCs
 */
#define PMU_CTL1              PMU_BASE+0x0018
/*
 * PMU_CTL1[4:0]   - bits are kept, meaning unknown
 * PMU_CTL1[8:5]   - zeros
 * PMU_CTL1[19:9]  - bits are kept, meaning unknown
 * PMU_CTL1[20]    - enables REMOADC6
 * PMU_CTL1[22:21] - bits are kept, meaning unknown
 * PMU_CTL1[23]    - highly likely enables VDD regulator
 * PMU_CTL1[29:24] - bits are kept, meaning unknown
 * PMU_CTL1[30]    - highly likely disables VCCOUT regulator by setting 1  (absent on 2273)
 * PMU_CTL1[31]    - set to 0 shutdowns/suspends the system
 * default at boot 0x86f12a14
 */
#define PMU_CTL2              PMU_BASE+0x001C // bits[3:0] regulate smth SD/MMC related.
/*
 * PMU_CTL2[2:0]   - highly likely SDMMC IO regulator min ? max ?, step ?
 * PMU_CTL2[3]     - highly likely SDMMC IO on/off
 * PMU_CTL2[11:8]  - VCC_DDR regulator min 1.4 max 2.65, step 0.1/0.05 see table:
 *                         | value | voltage |
 *                         |     0 |    1.40 |
 *                         |     1 |    1.50 |
 *                         |     2 |    1.55 |
 *                         |     3 |    1.60 |
 *                         |     4 |    1.70 |
 *                         |     5 |    1.80 |
 *                         |     6 |    1.85 |
 *                         |     7 |    1.90 |
 *                         |     8 |    2.00 |
 *                         |     9 |    2.10 |
 *                         |    10 |    2.20 |
 *                         |    11 |    2.30 |
 *                         |    12 |    2.40 |
 *                         |    13 |    2.50 |
 *                         |    14 |    2.60 |
 *                         |    15 |    2.65 |
 * PMU_CTL2[23]    - enables VCC_DDR regulator
 * PMU_CTL2[27:24] - VDD regulator min 0.9 max 1.7, step 0.05, also regulates SVDD (Standby VDD)
 * PMU_CTL2[30:28] - VCC regulator min 2.6 max 3.3, step 0.1, also regulates SVCC (Standby VCC)
 * rest bits are kept, meaning unknown
 * default at boot 0xf6cf9dd5
 */
#define PMU_BDG_CTL           PMU_BASE+0x0020
/*
 * PMU_BDG_CTL[7]     - usb iram related (maybe retention during sleep)
 * PMU_BDG_CTL[11:8]  - voltage regulator, related to core pll frequency (0 - <84MHz, 1 - <228M, 2 <372, 3 - <426, 4 >=426 )
 * PMU_BDG_CTL[15]    - set it leads to reboot in a few seconds.
 * PMU_BDG_CTL[16]    - cleared in brecf.bin, cleared on wakeup in pm.ko. maybe enables smth, go figure where
 * PMU_BDG_CTL[23:18] - Remote 6-bit ADC (REMOADC6), used as LRADC keypad
 * cleared: 0xf0fe0900 set: 0xf3ffffff
 * default at boot: 0x02fe0b6a
 */
#define PMU_REG_24            PMU_BASE+0x0024 // used in charge.ko
/*
 * PMU_REG_24[13] - used to detect that charging mos needs reset
 */
#define PMU_CHG               PMU_BASE+0x0028 // bits 23 and 18 are used in shutoff.bin (set:0xf67ffff1 clear:0x00040001)
/*
 * to start charging:  PMU_CHARGER |= 0x8000da00;
 * to stop  charging:  PMU_CHARGER &= ~BIT(31);
 * external power connected: PMU_CHARGER & 0x840000 != 0
 * is charging: (PMU_CHARGER & BIT24 == 0) && (PMU_CHARGER & BIT23 != 0)
 * get current scale? : (PMU_CHARGER >> 1) & 7
 * PMU_CHARGER[3:1]   - 2 minutes of current scale >= 4 means that you can increase charging current.
 * PMU_CHARGER[6:4]   - target charging current [50mA,100,150,200,250,300,400,500]
 * PMU_CHARGER[10]    - enabled by start charging, cleared when set a new charging current
 * PMU_CHARGER[18]    - used in aotg_monitor to check vbus (one of three ways to do it). won't work in our case.
 * PMU_CHARGER[19]    - enabled by pm.ko during shutdown if battery adc level > 110 (maybe constant voltage mode?)
 * PMU_CHARGER[27]    - signals that the battery is about to full (high), but battery voltage must be checked too (BATADC >= 0x78).
 */
#define PMU_REG_2C            PMU_BASE+0x002C // bits[8:7] are used in brecf (verifies for 0b01 & 0b11 and clears after)
/*
 * PMU_REG_2C[1:0]    - usb related field
 * PMU_REG_2C[10]     - used in aotg_monitor to check vbus (one of three ways to do it). won't work in our case.
 * PMU_REG_2C[25:24]  - usb related field
 * PMU_REG_2C[27:26]  - usb related field
 */
#define PMU_REG_44            PMU_BASE+0x0044 // used by startup.bin && lcd.bin (bit 2 used in shutoff.bin)
#define PMU_REG_58            PMU_BASE+0x0058 // bit[4] set by NAND BROM driver. bits[6:5] regulate SDMMC IO voltage (0b10 -> 1V8) bit[4] enable regulator


#define CMU_BASE      0xB0010000
#define CMU_COREPLL   CMU_BASE+0x0000
/*
 * CMU_COREPLL[7:0]   - Core PLL multiplier, 0-1530MHz, but 672MHz (0x70) seems maximal physically stable.
 * CMU_COREPLL[9:8]   - highly likely enables Core PLL, only bootable combo is 0b11
 * CMU_COREPLL[11:10] - state kept, 0s by default, meaning unknown, corepll seems unaffected.
 * CMU_COREPLL[12]    - looks like Core to NAND clock gate. Set by NAND BROM init routine. Path selected by CMU_NANDCLK[4]
 * CMU_COREPLL[13]    - state kept, set to 1 by default, meaning unknown, corepll seems unaffected.
 * CMU_COREPLL[31:14] - state kept, 0s by default, meaning unknown, corepll seems unaffected.
 */
#define CMU_DDRPLL    CMU_BASE+0x0004
/*
 * ATJ2273C
 * CMU_DDRPLL[6:0]   - DRAM PLL multiplier, 0-762MHz, maximal known preset is for 216MHz, maximal working for 204MHz. All presets don't use bit 0.
 * CMU_DDRPLL[11:7]  - state kept, meaning unknown.
 * CMU_DDRPLL[12]    - Enable the PLL.
 * CMU_DDRPLL[15:13] - state kept, meaning unknown. bit 15 degrades DRAM read speed, when set.
 * CMU_DDRPLL[31:16] - seems absent (read always as 0)
 *
 * ATJ2273S
 * CMU_DDRPLL[2:0]   - PLL divisor 1/1.5/2/3/4 (5/6/7 weren't checked)
 * CMU_DDRPLL[9:3]   - PLL multiplier freq=6*x+12 (MHz)
 * CMU_DDRPLL[11:10] - maybe multiplier as well
 */
#define CMU_AUDIOPLL  CMU_BASE+0x0008 // used in startup.bin and sndrv.ko
/*
 * looks like CMU_AUDIOPLL of ATJ225x:
 * CMU_AUDIOPLL = CMU_AUDIOPLL & 0xfffffff0 | 0x10 | (someval);
 * CMU_AUDIOPLL = CMU_AUDIOPLL & 0xffffe8f7 | ((someval & 7) << 8);
 * CMU_AUDIOPLL |= 0x1008; // 44.1kHz rate selection (DAC only), found in branch of ADC enable
 * CMU_AUDIOPLL |= 0x10;   // found in branch of ADC enable
 */
#define CMU_HDMIPLL   CMU_BASE+0x000c
#define CMU_BUSCLK    CMU_BASE+0x0010
/*
 * Valid for ATJ2273C:
 * CMU_BUSCLK[1:0] - looks like Core clock mux (2->CorePLL 1->HOSC TODO: prove that 1 is HOSC by comparing time, rest???)
 * CMU_BUSCLK[2] - seems absent (read always as 0)
 * CMU_BUSCLK[3] - doesn't start when set, maybe suspend flag???
 * CMU_BUSCLK[5:4] - looks like CPU divisor or Core PLL divisor
 * CMU_BUSCLK[7:6] - seems absent (read always as 0)
 * CMU_BUSCLK[9:8] - looks like System Clock (AHB clock), parent is CPU clock.
 * CMU_BUSCLK[11:10] - seems absent (read always as 0)
 * CMU_BUSCLK[15:12] - looks like Peripheral Clock divisor (APB clock) parent is AHB clock
 * CMU_BUSCLK[24:16] - seems absent (read always as 0)
 * CMU_BUSCLK[31:25] - state kept, 0s by default, look like wakeup sources (see ATJ225x CMU_BUSCLK)
 *
 * ATJ2273S looks different, TODO prove that:
 * CMU_BUSCLK[7:6] - looks like System Clock (AHB clock), parent is CPU clock.
 * CMU_BUSCLK[11:8] - looks like Peripheral Clock divisor (APB clock) parent is AHB clock
 */
#define CMU_LCDCLK    CMU_BASE+0x0018 // name evaluated from reverse engineering lcd.ko
/*
 * CMU_LCDCLK[5] looks like gate clock TODO: go figure by LCD_STATUS polling
 * CMU_LCDCLK[4:0] divisor, 2273C not linear: [2,3,4,5,6,7,8,9,10,12,18,24,27,30,33,36] 2273S looks linear
 * 2273C parent clock is NAND PLL, highly likely might be reassigned (TODO: find reg and bits)
 * 2273S parent clock is AHB
 */
#define CMU_DECLK     CMU_BASE+0x001C // used in fb.ko bits[5:0] divisor, parent seems to be LCDPLL, linear /1 /2 and so on. (Display Engine clock?)
#define CMU_AE_CLK    CMU_BASE+0x0020 // called AE_CLK in sndrv.ko
#define CMU_LCDPLL    CMU_BASE+0x0028 // name evaluated from reverse engineering lcd.bin
/*
 * NB: 2279's lcd.ko don't use it, lcd parent is AHB clock there.
 * NB: on 2273C has no effect on LCD pixel clock
 *
 * CMU_LCDPLL[1:0] LCD clock source: [0 -> 50.4MHz, 1->108MHz, 2->297MHz, 3->invalid]
 * CMU_LCDPLL[2]   ? gate clock ?
 * CMU_LCDPLL[6]   ??? cleared in fb.bin
 * CMU_LCDPLL[8]   ? gate clock ?
 * CMU_LCDPLL[11]  ??? cleared in fb.bin
 */
#define CMU_NANDPLL   CMU_BASE+0x002C // name evaluated from reverse engineering storage.bin, bits[8] - enable PLL, bits[7:0] multiplier 6MHz step
#define CMU_NANDCLK   CMU_BASE+0x0034 // name evaluated from reverse engineering BROM bits[1:0] divisor /1 /2 /4 /8?, bit[4] PLL source {0-nand pll, 1-core pll}
#define CMU_SDCLK     CMU_BASE+0x0040
/*
 * NB: SD clock parent is AHB clock
 *
 * CMU_SDCLK[3:0]   - clock divisor, linear /1 .. /16
 * CMU_SDCLK[4]     - pre-input divisor, /1 or /128
 *
 */
#define CMU_UART0CLK  CMU_BASE+0x0044
#define CMU_UART1CLK  CMU_BASE+0x0048
#define CMU_DMACLK    CMU_BASE+0x0050
/*
 * CMU_DMACLK[0]      - Enable DMA4
 * CMU_DMACLK[1]      - Enable DMA5
 * CMU_DMACLK[2]      - Enable DMA6
 */
#define CMU_PWM0CLK   CMU_BASE+0x005C // name assigned by induction, although PWM0 is absent on 2273
#define CMU_PWM1CLK   CMU_BASE+0x0060 // found by reverse engineering, S500 naming scheme used.
#define CMU_PWM2CLK   CMU_BASE+0x0064 // name assigned by induction
#define CMU_PWM3CLK   CMU_BASE+0x0068 // name assigned by induction
/*
 * CMU_PWMxCLK[9:0] - highly likely freq divisor, S500 meaning is /1 ... /1024.
 * CMU_PWMxCLK[12]  - highly likely S500 source select LOSC(0) / HOSC(1).
 *
 * NB: assuming 0x1010 is ok for backlight PWM: results in PWM freq (24M / 17 / 64 == 22kHz)
 * NB: matches S500 PWM
 */
#define CMU_REG_7C    CMU_BASE+0x007C // USB related, maybe USB PLL enable
#define CMU_DEVCLKEN  CMU_BASE+0x0080 // see TABLE 1 below
#define CMU_DEVCLKEN1 CMU_BASE+0x0084 // see TABLE 1 below
#define CMU_DEVRST    CMU_BASE+0x0088 // see TABLE 1 below
#define CMU_DEVRST1   CMU_BASE+0x008C // see TABLE 1 below

/* !!! Doesn't match the 227x datasheet
 * RTC registers not detected
 * NB: input clock frequency for timers is:  APB clock.
 * Whereas APB clock derived from AHB and AHB derived from CPU clock.
 */
#define RTC_BASE     0xB0018000
#if SOC_VERSION == ATJ2273C
#define RTC_CTL      RTC_BASE+0x0000  // no idea what's that, bit[1] can be set, sometimes bit[0] appears set.
#define RTC_WDCTL    RTC_BASE+0x0004  // matches RTC_WDCTL description but not position
#define RTC_T0CTL    RTC_BASE+0x0008  // matches RTC_T0CTL description but not position
#define RTC_T0       RTC_BASE+0x000C  // matches RTC_T0    description but not position
#define RTC_T1CTL    RTC_BASE+0x0010  // matches RTC_T1CTL description but not position
#define RTC_T1       RTC_BASE+0x0014  // matches RTC_T1    description but not position
#else /* ATJ2273S as per datasheet */
#define RTC_CTL0     RTC_BASE+0x0000
#define RTC_DHMSALM  RTC_BASE+0x0004
#define RTC_YMDALM   RTC_BASE+0x0008
#define RTC_TIMER    RTC_BASE+0x000C
#define RTC_CTL1     RTC_BASE+0x0010
#define RTC_DHMS     RTC_BASE+0x0014
#define RTC_YMD      RTC_BASE+0x0018
#define RTC_WDCTL    RTC_BASE+0x001C
#define RTC_T0CTL    RTC_BASE+0x0020
#define RTC_T0       RTC_BASE+0x0024
#define RTC_T1CTL    RTC_BASE+0x0028
#define RTC_T1       RTC_BASE+0x002C
#endif
#define OTG_BASE     0xB0018080       // not sure
#define USB_PDR0     OTG_BASE+0x0000  // PMU_USBPDR like, USBxECS in S500
#define USB_PDR1     OTG_BASE+0x0004  // PMU_USBPDR like, USBxECS in S500
#if SOC_VERSION == ATJ2273S
# undef OTG_BASE
# undef USB_PDR0
# undef USB_PDR1
# define USB_PDR0 PMU_REG_2C
#endif

#define INTC_BASE         0xB0020000
#define INTC_PD           INTC_BASE+0x0000
#define INTC_MSK          INTC_BASE+0x0004
#define INTC_CFG0         INTC_BASE+0x0008
#define INTC_CFG1         INTC_BASE+0x000C
#define INTC_CFG2         INTC_BASE+0x0010
#define INTC_EXTCTL       INTC_BASE+0x0014
#define INTC0_EXTTYPE_CTL INTC_BASE+0x0018

/* SRAM at b4060000..b4066000 */
#define SRAMOC_BASE  0xB0030000
#define SRAMOC_CTL   SRAMOC_BASE+0x0000 // reverse engineered from storage.bin, bit[19] enables/disables SRAM for DMA0..1
/*
 * looks identical to SRAMOC_CTL of ATJ2135 but nope, all set is 0xb0030000
 * SRAMOC_CTL[19]    - priority: 0 - AHB, 1-SCH (Special Channel for DMA)
 *
 */


#define DAC_BASE     0xB0100000
#define DAC_CTL      DAC_BASE+0x0000
/*
 * DAC_CTL = DAC_CTL & 0xffffff0f | 0x70; // no idea
 * DAC_CTL = DAC_CTL & 0xe7ffffff | (2 << 27); // no idea
 * DAC_CTL |= BIT(14); // no idea
 * DAC_CTL |= BIT(9);  // no idea, maybe MOEN?
 * DAC_CTL &= 0xfffffcfd; // two bit fields?
 * DAC_CTL = DAC_CTL & 0xffffe7ff | (0 << 11); // looks like a mixer/multiplexer
 * DAC_CTL = DAC_CTL & 0xffffe7ff | (1 << 11);
 * DAC_CTL = DAC_CTL & 0xffffe7ff | (2 << 11);
 * DAC_CTL = DAC_CTL & 0xffffe7ff | (3 << 11);
 * DAC_CTL &= 0x9fffffff; // no idea used in disable/stop
 * DAC_CTL |= 0x60000000; // no idea
 * DAC_CTL |= BIT(1);  // no idea
 * DAC_CTL |= BIT(8);  // no idea
 * DAC_CTL |= BIT(0);  // enable
 * DAC_CTL &= ~(BIT(1)|BIT(0));  // disable
 * DAC_CTL = DAC_CTL &  0xe7ffffff | 0x10000000;
 *
 * settable bits: 7fc0ffff
 * default reset: 00000090
 * DAC_CTL[0]     - same as ATJ225x
 * DAC_CTL[1]     - same as ATJ225x
 * DAC_CTL[2]     - no sound, fifo even not started
 * DAC_CTL[11]    - likely switches between S16LE and S24LE
 * DAC_CTL[22]    - no sound, fifo even not started
 * DAC_CTL[26]    - no sound, fifo working
 * DAC_CTL[28:27] - ??
 * DAC_CTL[30:29] - ?? somehow related to ic_type == 0x09
 */
#define DAC_FIFOCTL  DAC_BASE+0x0004
/*
 * FIFO depth 24 words
 * DAC_FIFOCTL = DAC_FIFOCTL & 0xfffffff3 | (0 << 2); // maybe FINS
 * DAC_FIFOCTL = DAC_FIFOCTL & 0xfffffff3 | (1 << 2);
 * DAC_FIFOCTL = DAC_FIFOCTL & 0xfffffff3 | (2 << 2);
 * DAC_FIFOCTL = DAC_FIFOCTL & 0xfffffff3 | (3 << 2);
 * DAC_FIFOCTL = DAC_FIFOCTL & 0xffff1fff | (0 << 13); // maybe EMCO
 * DAC_FIFOCTL = DAC_FIFOCTL & 0xffff1fff | (1 << 13);
 * DAC_FIFOCTL = DAC_FIFOCTL & 0xffff1fff | (2 << 13);
 * DAC_FIFOCTL = DAC_FIFOCTL & 0xffff1fff | (3 << 13);
 * DAC_FIFOCTL = DAC_FIFOCTL & 0xffff1fff | (7 << 13);
 * DAC_FIFOCTL &= ~1;DAC_FIFOCTL |= 1; // FIRT (definitely FIFO reset)
 * DAC_FIFOCTL |= 0x20;
 * bits 11,13,14,15 - DMA won't start when any of them set, CPU won't start with 11,13,14. CPU starts with 15 but no sound.
 * settable bits: 0001e8ef
 * default reset: 00000004
 * DAC_FIFOCTL[0]     - FIRT (FIFO Reset) (bit 0 on 59C)
 * DAC_FIFOCTL[3:2]   - ??
 * DAC_FIFOCTL[4]     - FUF (FIFO Full Flag) (bit 11 on 59C)
 * DAC_FIFOCTL[5]     - FEDE (FIFO Empty DRQ Enable) (bit 8 on 59C)
 * DAC_FIFOCTL[7]     - FEIP (FIFO Empty Irq Pending) (bit 10 on 59C)
 * DAC_FIFOCTL[12]    - definitely DDRF (same 59C)
 * DAC_FIFOCTL[15:13] - ??
 * Didn't find EMCO bits.
 *
 * ATJ2273C:
 * DAC_FIFOCTL &= 0xfffbffff;
 * DAC_FIFOCTL |= 0x00040000;
 * if (DAC_FIFOCTL & 0x00040000) {}
 * likely BIT(18) is FINS (0 - APB, 1 - ADC)
 * DAC_FIFOCTL &= ~1; DAC_FIFOCTL |= 1; // FIRT (definitely FIFO reset)
 * DAC_FIFOCTL[4]     - FUF (FIFO Full Flag) (bit 11 on 59C)
 * DAC_FIFOCTL[7]     - FEIP (FIFO Empty Irq Pending) (bit 10 on 59C)
 */
#define DAC_DAT      DAC_BASE+0x0008
#define DAC_DEBUG    DAC_BASE+0x000C
#define DAC_ANALOG   DAC_BASE+0x0010
/*
 * DAC_ANALOG = DAC_ANALOG & 0xffffff03 | (value << 2); value 0..40; // looks like HAVC of 2259 where it was 5-bit long
 * DAC_ANALOG = DAC_ANALOG & 0xffff8fff | 0x1000; // no exact match in 2259
 * DAC_ANALOG = DAC_ANALOG & 0xffff8fff | 0x0000;
 * DAC_ANALOG = DAC_ANALOG & 0xfffff8ff | 0x0000;
 * DAC_ANALOG |= BIT(15); // no exact match in 2259
 * DAC_ANALOG &= BIT(0);  // EN(disable) Analog circuit
 * DAC_ANALOG |= BIT(0);  // EN(enable) Analog circuit
 * DAC_ANALOG |= BIT(10); // Maybe unmute?
 *
 * settable bits: ffffffff
 * default reset: 15552000 (2259 default is 2155a000)
 * Highly likely for ATJ2273S:
 * DAC_ANALOG[0]     - Enable
 * DAC_ANALOG[1]     - ??
 * DAC_ANALOG[7:3]   - DAC output gain (max 40dec)
 * DAC_ANALOG[8]     - MIMM (Mic Input to analog Mixer Mute)
 * DAC_ANALOG[9]     - FIMM (FM  Input to analog Mixer Mute)
 * DAC_ANALOG[10]    - PBM  (Internal DAC Playback Mute)
 * DAC_ANALOG[14:12] - ?
 *
 * ATJ2273C:
 * DAC_ANALOG = DAC_ANALOG & 0xe3ffffff | 0x0000;
 * var = (DAC_ANALOG >> 16) & 0x3f; - likely volume control
 * DAC_ANALOG |= BIT(27);
 * DAC_ANALOG &= ~BIT(27);
 * DAC_ANALOG &= ~BIT(26);
 */
#define DAC_ANALOG2   DAC_BASE+0x0014 // no idea, bits 8,9,10,11,13 are set on enabling separately bits[15:14] set to 0b01, bits 9,10,15:14 cleared later
/*
 * DAC_ANALOG2 |= BIT(8 or 9 or 10 or 11 or 13);
 * DAC_ANALOG2 &= ~BIT(9 or 10 or 13);
 * DAC_ANALOG2 = DAC_ANALOG2 & ~(BIT(15)|BIT(14)) | (1 << 14);
 * DAC_ANALOG2 = DAC_ANALOG2 & ~(BIT(15)|BIT(14)) | (0 << 14);
 * DAC_ANALOG2 |= 3 << 6;
 * DAC_ANALOG2 = DAC_ANALOG2 & 0xffffffc0 | 0x67;
 *
 * settable bits: 00ffffff
 * default reset: 00050024
 *
 * ATJ2273C's DAC_ANALOG2:
 * BIT(3) increases output noise maybe smth like "Master Playback Switch"
 * BIT(9) reduces output noise
 * default reset: 441b0800
 */
#define DAC_REG_18   DAC_BASE+0x0018 // DAC_REG_18 = val; settable bits ffffffff
/*
 * DAC_REG_18 = 0x13001904 for 32kHz
 * DAC_REG_18 = 0x12001904 for 48kHz
 * DAC_REG_18 = 0x10001904 for others
 * also there's a field at offset 16 which enabled via BIT(1)
 */
#define DAC_REG_1C   DAC_BASE+0x001C // DAC_REG_1C = 0; settable bits 0000ffff
#define DAC_REG_20   DAC_BASE+0x0020 // maybe related to HDMI? bits[15:8] - master volume, bits[5:4] ?, bit0 set and clear; settable bits 0000ffff; default reset 0000be1e


#define ADC_BASE     0xB0110000
#define ADC_CTL      ADC_BASE+0x0000
/*
 * ADC_CTL |= 0x03;    // looks like set both ADRE & ADLE of 225x (ADC R/L chan enable) not match the positions
 * ADC_CTL |= 0x0c;    // looks like set both MIRE & MILE of 225x (Mic R/L chan enable) not match the positions, definitely a gain-source for ADC
 * ADC_CTL &= ~0x0c;   // looks like clear both MIRE & MILE of 225x (Mic R/L chan disable)
 * ADC_CTL |= BIT(18); // reserved in 2259 used in pair with MIRE+MILE set. maybe MIC bias enable (VMIC_CTL)
 * ADC_CTL |= 0x180;   // looks like set both LIRE & LILE of 225x (Line In R/L chan enable) not match the positions, definitely a gain-source for ADC
 * ADC_CTL &= ~0x180;  // looks like clear both LIRE & LILE of 225x (Line In R/L chan disable)
 * ADC_CTL = ADC_CTL & ~(BIT(13) | BIT(12)) | (val << 12); // maybe ADCINS (ADC input source) not match the position, set to 0b01 when set LIxE and to 0b00 when MIxE
 * ADC_CTL |= BIT(19); // maybe ENable?
 * ADC_CTL = ADC_CTL & 0xffff3fff | ((val & 3) << 14);
 * ADC_CTL = ADC_CTL & 0xffffff8f | ((val & 7) << 4);
 * ADC_CTL = ADC_CTL & 0xfffff1ff | ((val & 7) << 9);
 *
 * Likely that:
 * ADC_CTL[1:0]   - ADRE and ADLE, on 225x they are [5:4]
 * ADC_CTL[3:2]   - MIRE and MILE, on 225x they are [7:6]
 * ADC_CTL[6:4]   - MICG,          on 225x it is    [10:8]
 * ADC_CTL[8:7]   - FMRE and FMLE, on 225x they are [12:11]
 * ADC_CTL[11:9]  - FMGC,          on 225x it is    [15:13]
 * ADC_CTL[13:12] - ADCINS,        on 225x it is    [22:21]
 * ADC_CTL[15:14] - ADCINGC,       on 225x it is    [24:23]
 * TODO find VMIC_CTL and resolve bits [19:18]
 * - no Line-in controls (at least on 2273).
 */
#define ADC_FIFOCTL  ADC_BASE+0x0004
/*
 * ADC_FIFOCTL |= 8; // maybe FFIP (FIFO full IRQ pending)
 * ADC_FIFOCTL |= 1; // FIRT enable from reset
 * ADC_FIFOCTL &= ~1; // FIRT disable from reset
 */
#define ADC_DAT      ADC_BASE+0x0008
#define ADC_DEBUG    ADC_BASE+0x000C
#define ADC_ANALOG   ADC_BASE+0x0010


#define UART0_BASE   0xB0160000
#define UART0_CTL    UART0_BASE+0x0000
#define UART0_RXDAT  UART0_BASE+0x0004
#define UART0_TXDAT  UART0_BASE+0x0008
#define UART0_STAT   UART0_BASE+0x000C
#define IRCCTL       UART0_BASE+0x0050
#define IRCSTAT      UART0_BASE+0x0054
#define IRCCC        UART0_BASE+0x0058
#define IRCKDC       UART0_BASE+0x005C

#define UART1_BASE   0xB0168000
#define UART1_CTL    UART1_BASE+0x0000
#define UART1_RXDAT  UART1_BASE+0x0004
#define UART1_TXDAT  UART1_BASE+0x0008
#define UART1_STAT   UART1_BASE+0x000C

#define I2C_BASE       0xB0180000
#define I2C_CTL        I2C_BASE+0x0000
#define I2C_CLKDIV     I2C_BASE+0x0004
#define I2C_STAT       I2C_BASE+0x0008
#define I2C_ADDR       I2C_BASE+0x000C
#define I2C_DAT        I2C_BASE+0x0010

#define KEYSCAN_BASE 0xB01A0000
#define KEYSCAN_CTL  KEYSCAN_BASE+0x0000
#define KEYSCAN_DAT  KEYSCAN_BASE+0x0004

#define GPIO_BASE    0xB01C0000
#define GPIO_AOUTEN  GPIO_BASE+0x0000
#define GPIO_AINEN   GPIO_BASE+0x0004
#define GPIO_ADAT    GPIO_BASE+0x0008
#define GPIO_BOUTEN  GPIO_BASE+0x000C
#define GPIO_BINEN   GPIO_BASE+0x0010
#define GPIO_BDAT    GPIO_BASE+0x0014
#define MFP_CTL0     GPIO_BASE+0x0018
#define MFP_CTL1     GPIO_BASE+0x001C
#define MFP_CTL2     GPIO_BASE+0x0020
#define MFP_CTL3     GPIO_BASE+0x0024
#define PWM0_CTL     GPIO_BASE+0x0040 // PWM0 is absent on 2273
#define PWM1_CTL     GPIO_BASE+0x0044 // used for backlight
#define PWM2_CTL     GPIO_BASE+0x0048
#define PWM3_CTL     GPIO_BASE+0x004C
/*
 * PWMx_CTL[5:0]  - duty cycle
 * PWMx_CTL[8]    - polarity
 */
#define PAD_DRV0     GPIO_BASE+0x0088
#define PAD_DRV1     GPIO_BASE+0x008C // looks identical to DS: in lcd.bin: PAD_DRV1 |= 0x3c00000; // increases drive strength for all LCD pins
#define PAD_DRV2     GPIO_BASE+0x0090

#define SPL_BASE       0xB0200000
#define CHIP_FLAGS     SPL_BASE+0x0000 // BIT(31) is used in BROM for separate logic on different chip implementations, highly likely FPGA or production threshold, it controls amount of time to wait for results etc

#define DMA_BASE       0xB0220000
#define DMA_CTL        DMA_BASE+0x0000
/*
 * DMA_CTL[3:0]      - Looks like CPUPRIO
 * DMA_CTL[16]       - DMA0 Reset, no need to clear this bit
 * DMA_CTL[17]       - DMA1 Reset, no need to clear this bit
 * DMA_CTL[18]       - DMA2 Reset, no need to clear this bit
 * DMA_CTL[19]       - DMA3 Reset, no need to clear this bit
 * DMA_CTL[20]       - DMA4 Reset, no need to clear this bit
 * DMA_CTL[21]       - DMA5 Reset, no need to clear this bit
 * DMA_CTL[22]       - DMA6 Reset, no need to clear this bit
 */
#define DMA_IRQEN      DMA_BASE+0x0004
/*
 * DMA_IRQEN[0]      - DMA0 Transmit done IRQ enable flag
 * DMA_IRQEN[1]      - DMA0 Half done IRQ enable flag
 * DMA_IRQEN[2]      - DMA1 Transmit done IRQ enable flag
 * DMA_IRQEN[3]      - DMA1 Half done IRQ enable flag
 * DMA_IRQEN[4]      - DMA2 Transmit done IRQ enable flag
 * DMA_IRQEN[5]      - DMA2 Half done IRQ enable flag
 * DMA_IRQEN[6]      - DMA3 Transmit done IRQ enable flag
 * DMA_IRQEN[7]      - DMA3 Half done IRQ enable flag
 * DMA_IRQEN[8]      - DMA4 Transmit done IRQ enable flag
 * DMA_IRQEN[9]      - DMA4 Half done IRQ enable flag
 * DMA_IRQEN[10]     - DMA5 Transmit done IRQ enable flag
 * DMA_IRQEN[11]     - DMA5 Half done IRQ enable flag
 * DMA_IRQEN[12]     - DMA6 Transmit done IRQ enable flag
 * DMA_IRQEN[13]     - DMA6 Half done IRQ enable flag
 */
#define DMA_IRQPD      DMA_BASE+0x0008 /* bits similar to DMA_IRQEN */

#define DMACHAN(x)     (DMA_BASE+0x0100 + 0x30 * (x)) // 7 channels , 4 normal and 3 special. DMA2 used for SDMMC DMA0&1 for sound. special channels have to be enabled somewhere
#define DMACH_MODE(x)  DMACHAN(x)+0x00
/*
 * modes in use by SDMMC: (maybe USB? D705D6h, 5D600D7h), (these 2 are for IRAM 38405D6h, 5D60384h), (and these seems for SDRAM 51205D6h, 5D60512h)
 * mode for ADC: 0x83120343
 * mode for DAC: 0x83430312
 * for SD_DAT as destination mode is 0x5d50512, in reverse order 0x51205d5
 * 0x05d5 according to ATJ225x DS means DFXS=yes DTRANWID=32bit DTRG=26 DFXA=y  DDIR=increment DCOL=yes? DDSP=no DBURLEN=single
 * 0x05d6 according to ATJ225x DS means DFXS=no  DTRANWID=???!! DTRG=26 DFXA=y  DDIR=increment DCOL=yes? DDSP=no DBURLEN=single
 * 0x0512 according to ATJ225x DS means SFXS=no  STRANWID=16bit STRG=2  SFXA=y! SDIR=increment SCOL=yes? SDSP=no SBURLEN=single
 * 0x0384 according to ATJ225x DS means SFXS=no  STRANWID=32bit STRG=16 SFXA=y! SDIR=decrement SCOL=no   SDSP=no SBURLEN=single
 *
 * 0x05d5,0x05d6 - SD/MMC, why 2? SDMMC works well with 0x56
 * 0x05d4 - NAND FIFO
 * 0x0504 - IRAM (nand)
 * 0x0512 - SDRAM (nand)
 * 0x00d7 - USB (nand) also seen 0x05d7 when USB->NAND, highly likely 0x05xx means xTRANWID=32-bit and xFXS=yes while 0x00xx means xTRANWID=8-bit and xFXS=no, alternatively it might be xBURLEN
 *
 * on ATJ2273C visible bits are 0x805f005f for channels 0-3
 * for channels 4-5 they are    0xf05f005f
 * channels 4, 5 can't transfer MEM to MEM, not sure about any DEV to MEM and back.
 *
 * DMACH_MODE[4:0]    - Trigger source a.k.a STRG
 * DMACH_MODE[6]      - Fixed address SFXA
 * DMACH_MODE[20:16]  - Trigger destination a.k.a DTRG (list of DRQs below)
 * DMACH_MODE[22]     - Fixed address DFXA
 * DMACH_MODE[31]     - Cyclic
 * DRQs list of known: 3:DAC & ADC, 4:IRAM, 18:SDRAM, 20:NAND, 21-22:SDMMC, 23:USB. TODO: rest.
 */
#define DMACH_SRC(x)   DMACHAN(x)+0x04
#define DMACH_DST(x)   DMACHAN(x)+0x08
#define DMACH_CNT(x)   DMACHAN(x)+0x0C
#define DMACH_REM(x)   DMACHAN(x)+0x10
#define DMACH_CMD(x)   DMACHAN(x)+0x14
/*
 * cmds in use by SDMMC: 8000800h, 80080h,  1000800h, 10080h and 0
 * but it seems like the only bit 0 can be set. rest, even if set, can't be read back.
 */

// opaque reg names actually, meaning evaluated from reverse engineering
#define DDR_BASE       0xB0230000
#define DDR_EN         DDR_BASE+0x0000
/*
 * NOTE: might be same as SDR_CTL of ATJ2135.
 * DDR_EN[1:0]      - DDR type (1 - normal DDR 2V5, 2 - LPDDR 1V8)
 * ATJ2273S - looks like DDR_CTL in ATJ2273C
 * DDR_EN[5:4]    - DRAM capacity, 0-128Mbit 1-256 2-512 3-1024
 */
#define DDR_CTL        DDR_BASE+0x0004
/*
 * NOTE: might share some fields with SDR_CTL of ATJ2135.
 * DDR_CTL[5:4]    - DRAM capacity, 0-256Mbit 1-512 2-1024 3-2048
 */
#define DDR_CMD        DDR_BASE+0x0008
#define DDR_REG_0C     DDR_BASE+0x000C // bit[4] maybe reset controller,  bit[5] used to park DDR (into self-refresh)
#define DDR_REG_10     DDR_BASE+0x0010
#define DDR_REG_14     DDR_BASE+0x0014
#define DDR_DQS_DLY    DDR_BASE+0x0018
#define DDR_REG_1C     DDR_BASE+0x001C
#define DDR_CLK_CFG    DDR_BASE+0x0020
#define DDR_REG_28     DDR_BASE+0x0028
#define DDR_REG_30     DDR_BASE+0x0030
#define DDR_REG_34     DDR_BASE+0x0034
#define DDR_REG_38     DDR_BASE+0x0038
#define DDR_REG_3C     DDR_BASE+0x003C
#define DDR_REG_40     DDR_BASE+0x0040
#define DDR_REG_44     DDR_BASE+0x0044

#define SPI0_BASE      0xB0250000
#define SPI0_CTL       SPI0_BASE+0x0000
#define SPI0_CLKDIV    SPI0_BASE+0x0004
#define SPI0_STAT      SPI0_BASE+0x0008
#define SPI0_RXDAT     SPI0_BASE+0x000C
#define SPI0_TXDAT     SPI0_BASE+0x0010

#define SPI1_BASE      0xB0258000
#define SPI1_CTL       SPI1_BASE+0x0000
#define SPI1_CLKDIV    SPI1_BASE+0x0004
#define SPI1_STAT      SPI1_BASE+0x0008
#define SPI1_RXDAT     SPI1_BASE+0x000C
#define SPI1_TXDAT     SPI1_BASE+0x0010

 // looks identical to S500 except last register
#define SDMMC_BASE     0xB0278000
#define SD_EN          SDMMC_BASE+0x0000
#define SD_CTL         SDMMC_BASE+0x0004
#define SD_STATE       SDMMC_BASE+0x0008
#define SD_CMD         SDMMC_BASE+0x000C
#define SD_ARG         SDMMC_BASE+0x0010
#define SD_RSPBUF0     SDMMC_BASE+0x0014
#define SD_RSPBUF1     SDMMC_BASE+0x0018
#define SD_RSPBUF2     SDMMC_BASE+0x001C
#define SD_RSPBUF3     SDMMC_BASE+0x0020
#define SD_RSPBUF4     SDMMC_BASE+0x0024
#define SD_DAT         SDMMC_BASE+0x0028
#define SD_BLK_SIZE    SDMMC_BASE+0x002C
#define SD_BLK_NUM     SDMMC_BASE+0x0030


#define NAND_BASE     0xB0280000
#define NAND_CTL      NAND_BASE+0x0000 // bit[0] used for enable/disable unit, bit[8] used to select special bus for DMA, bits[13:12] shall be 0b00
#define NAND_STAT     NAND_BASE+0x0004 // bit[3] FSM busy, bit[4] read data ready, bit[5] write data wanted,  bit[31] reflects external ready/#busy signal
#define NAND_CFG      NAND_BASE+0x0008
/*
 * NAND_CFG[1:0]    - BCH redundancy type:
 *                    0 -  14 bytes per  512 bytes + user data, can recover up to 5 errors
 *                    1 -  42 bytes per 1024 bytes + user data, used for 4 first blocks, can recover up to 19 errors
 *                    2 -  70 bytes per 1024 bytes + user data, used for rest of blocks, can recover up to 27 errors
 *                    3 - 106 bytes per 1024 bytes + user data, can recover up to 35 errors
 * NAND_CFG[6:4]    - set to 0b010 for read(send cmd read)
 * NAND_CFG[9:8]    - amount of user (data in OOB region) to read prior ECC data: 2, 4, 6, 8 bytes
 */
#define NAND_BC       NAND_BASE+0x000C // count of bytes to read/write
#define NAND_DATA     NAND_BASE+0x0010 // highly likely read/write FIFO (used by BROM's NAND DMA and storage.bin)
#define NAND_COLADDR  NAND_BASE+0x0014
/*
 * NAND_COLADDR[15:0]  - Column address C1C2, MSB is C2 LSB is C1
 * NAND_COLADDR[31:16] - Alternative column address C1C2, MSB is C2 LSB is C1
 */
#define NAND_ROWADDR0 NAND_BASE+0x0018
/*
 * NAND_ROWADDR0[31:0]  - Row address R1R2R3[R4], MSB is C4 LSB is R1
 */
#define NAND_ROWADDR1 NAND_BASE+0x001C // set to zero
#define NAND_CMD_FSM0 NAND_BASE+0x0020
/*
 * NAND_CMD_FSM0[7:0]   - slot1 command code
 * NAND_CMD_FSM0[15:8]  - slot2 command code
 * NAND_CMD_FSM0[23:16] - slot3 command code
 * NAND_CMD_FSM0[31:24] - slot4 command code
 */
#define NAND_CMD_FSM_CTL0 NAND_BASE+0x0024
/*
 * NAND_CMD_FSM_CTL0[0]     - slot1, variable data read/write followed by the command
 * NAND_CMD_FSM_CTL0[1]     - slot1 unknown
 * NAND_CMD_FSM_CTL0[3:2]   - slot1 addressing scheme, 0x0 - no address, 0x1 - C1C2, 0x2 - R1R2R3, 0x3 - C1C2R1R2R3
 * NAND_CMD_FSM_CTL0[4]     - slot1, use alternate column address register field (NAND_COLADDR[31:16])
 * NAND_CMD_FSM_CTL0[5]     - slot1 command enabled (0 - don't send command code)
 * NAND_CMD_FSM_CTL0[6]     - slot1 executing enabled (skipped when 0)
 * NAND_CMD_FSM_CTL0[7]     - slot1 unknown (must be zero)
 * NAND_CMD_FSM_CTL0[15:8]  - slot2 fields with same meaning as for slot1
 * NAND_CMD_FSM_CTL0[23:16] - slot3 fields with same meaning as for slot1
 * NAND_CMD_FSM_CTL0[31:24] - slot4 fields with same meaning as for slot1
 */
#define NAND_CMD_FSM1 NAND_BASE+0x0028
/*
 * NAND_CMD_FSM0[7:0]   - slot5 command code
 * NAND_CMD_FSM0[15:8]  - slot6 command code
 * NAND_CMD_FSM0[23:16] - slot7 command code
 * NAND_CMD_FSM0[31:24] - slot8 command code
 */
#define NAND_CMD_FSM_CTL1 NAND_BASE+0x002C
/*
 * NAND_CMD_FSM_CTL0[7:0]   - slot5 fields with same meaning as for slot1
 * NAND_CMD_FSM_CTL0[15:8]  - slot6 fields with same meaning as for slot1
 * NAND_CMD_FSM_CTL0[23:16] - slot7 fields with same meaning as for slot1
 * NAND_CMD_FSM_CTL0[31:24] - slot8 fields with same meaning as for slot1
 */
#define NAND_FSM_START NAND_BASE+0x0038
/*
 * NAND_FSM_START[0]   - start executing FSM from slot1
 * NAND_FSM_START[1]   - data direction (0 - read / 1 - write) if slot CTL sets data bit this is the direction for that variable data
 * NAND_FSM_START[2]   - looks like ECC enable
 * NAND_FSM_START[4:3] - they're set or clear together, they seem used for enable scrambling/descrambling of data stored in NAND
 * the data loader code (first 32Mbytes) use scrambling technique, thus might be unrecoverable if xor pattern depends on specific ATJ chip.
 * Rest of nand (> 32M) is scrambled as well (maybe not everything though) but in addition, it's also encrypted somehow.
 */
#define NAND_ECCST0   NAND_BASE+0x003C
#define NAND_ECCST1   NAND_BASE+0x0040
#define NAND_ECCST2   NAND_BASE+0x0044
#define NAND_ECCST3   NAND_BASE+0x0048  // name just expanded to this
#define NAND_UDATAC0  NAND_BASE+0x004C  // set to -1
#define NAND_UDATAC1  NAND_BASE+0x0050  // set to -1
#define NAND_UDATAC2  NAND_BASE+0x0054  // set to -1
#define NAND_UDATAC3  NAND_BASE+0x0058  // set to -1
#define NAND_REG_5C   NAND_BASE+0x005C  // set to ???



#define USB_BASE           0xB0290000 /* names aligned to Owl driver */
#define USB_OUT0BC         USB_BASE+0x0000
#define USB_IN0BC          USB_BASE+0x0001
#define USB_EP0CS          USB_BASE+0x0002

#define USB_OUT1BCL        USB_BASE+0x0008
#define USB_OUT1BCH        USB_BASE+0x0009
#define USB_OUT1CON        USB_BASE+0x000A
#define USB_OUT1CS         USB_BASE+0x000B
#define USB_IN1BCL         USB_BASE+0x000C
#define USB_IN1BCH         USB_BASE+0x000D
#define USB_IN1CON         USB_BASE+0x000E
#define USB_IN1CS          USB_BASE+0x000F

#define USB_OUT2BCL        USB_BASE+0x0010
#define USB_OUT2BCH        USB_BASE+0x0011
#define USB_OUT2CON        USB_BASE+0x0012
#define USB_OUT2CS         USB_BASE+0x0013
#define USB_IN2BCL         USB_BASE+0x0014
#define USB_IN2BCH         USB_BASE+0x0015
#define USB_IN2CON         USB_BASE+0x0016
#define USB_IN2CS          USB_BASE+0x0017

#define USB_OUT3BCL        USB_BASE+0x0018
#define USB_OUT3BCH        USB_BASE+0x0019
#define USB_OUT3CON        USB_BASE+0x001A
#define USB_OUT3CS         USB_BASE+0x001B
#define USB_IN3BCL         USB_BASE+0x001C
#define USB_IN3BCH         USB_BASE+0x001D
#define USB_IN3CON         USB_BASE+0x001E
#define USB_IN3CS          USB_BASE+0x001F

#define USB_OUT4BCL        USB_BASE+0x0020
#define USB_OUT4BCH        USB_BASE+0x0021
#define USB_OUT4CON        USB_BASE+0x0022
#define USB_OUT4CS         USB_BASE+0x0023
#define USB_IN4BCL         USB_BASE+0x0024
#define USB_IN4BCH         USB_BASE+0x0025
#define USB_IN4CS          USB_BASE+0x0027
#define USB_IN4CON         USB_BASE+0x0026

#define USB_OUT5BCL        USB_BASE+0x0028
#define USB_OUT5BCH        USB_BASE+0x0029
#define USB_OUT5CON        USB_BASE+0x002A
#define USB_OUT5CS         USB_BASE+0x002B
#define USB_IN5BCL         USB_BASE+0x002C
#define USB_IN5BCH         USB_BASE+0x002D
#define USB_IN5CON         USB_BASE+0x002E
#define USB_IN5CS          USB_BASE+0x002F

#define USB_FIFO1DATA      USB_BASE+0x0084
#define USB_FIFO2DATA      USB_BASE+0x0088
#define USB_FIFO3DATA      USB_BASE+0x008C
#define USB_FIFO4DATA      USB_BASE+0x0090
#define USB_FIFO5DATA      USB_BASE+0x0094

#define USB_EP0INDATA_W0   USB_BASE+0x0100
#define USB_EP0INDATA_W1   USB_BASE+0x0104
#define USB_EP0INDATA_W2   USB_BASE+0x0108
#define USB_EP0INDATA_W3   USB_BASE+0x010C
#define USB_EP0INDATA_W4   USB_BASE+0x0110
#define USB_EP0INDATA_W5   USB_BASE+0x0114
#define USB_EP0INDATA_W6   USB_BASE+0x0118
#define USB_EP0INDATA_W7   USB_BASE+0x011C
#define USB_EP0INDATA_W8   USB_BASE+0x0120
#define USB_EP0INDATA_W9   USB_BASE+0x0124
#define USB_EP0INDATA_W10  USB_BASE+0x0128
#define USB_EP0INDATA_W11  USB_BASE+0x012C
#define USB_EP0INDATA_W12  USB_BASE+0x0130
#define USB_EP0INDATA_W13  USB_BASE+0x0134
#define USB_EP0INDATA_W14  USB_BASE+0x0138
#define USB_EP0INDATA_W15  USB_BASE+0x013C

#define USB_EP0OUTDATA_W0  USB_BASE+0x0140
#define USB_EP0OUTDATA_W1  USB_BASE+0x0144
#define USB_EP0OUTDATA_W2  USB_BASE+0x0148
#define USB_EP0OUTDATA_W3  USB_BASE+0x014C
#define USB_EP0OUTDATA_W4  USB_BASE+0x0150
#define USB_EP0OUTDATA_W5  USB_BASE+0x0154
#define USB_EP0OUTDATA_W6  USB_BASE+0x0158
#define USB_EP0OUTDATA_W7  USB_BASE+0x015C
#define USB_EP0OUTDATA_W8  USB_BASE+0x0160
#define USB_EP0OUTDATA_W9  USB_BASE+0x0164
#define USB_EP0OUTDATA_W10 USB_BASE+0x0168
#define USB_EP0OUTDATA_W11 USB_BASE+0x016C
#define USB_EP0OUTDATA_W12 USB_BASE+0x0170
#define USB_EP0OUTDATA_W13 USB_BASE+0x0174
#define USB_EP0OUTDATA_W14 USB_BASE+0x0178
#define USB_EP0OUTDATA_W15 USB_BASE+0x017C

#define USB_SETUPDATA_W0   USB_BASE+0x0180
#define USB_SETUPDATA_W1   USB_BASE+0x0184

#define USB_INXIRQ         USB_BASE+0x0188
#define USB_OUTXIRQ        USB_BASE+0x018A
#define USB_USBIRQ         USB_BASE+0x018C
#define USB_OUTXPNGIRQ     USB_BASE+0x018E
#define USB_INXIEN         USB_BASE+0x0194
#define USB_OUTXIEN        USB_BASE+0x0196
#define USB_USBIEN         USB_BASE+0x0198
#define USB_OUTXPNGIEN     USB_BASE+0x019A
#define USB_INXTOKIRQ      USB_BASE+0x0190
#define USB_OUTXTOKIRQ     USB_BASE+0x0191
#define USB_INXTOKIEN      USB_BASE+0x019C
#define USB_OUTXTOKIEN     USB_BASE+0x019D
#define USB_IVECT          USB_BASE+0x01A0
#define USB_ENDPRST        USB_BASE+0x01A2
#define USB_USBCS          USB_BASE+0x01A3
#define USB_FRMNRL         USB_BASE+0x01A4
#define USB_FRMNRH         USB_BASE+0x01A5
#define USB_FNADDR         USB_BASE+0x01A6
#define USB_CLKGATE        USB_BASE+0x01A7
#define USB_FIFOCTRL       USB_BASE+0x01A8

#if SOC_VERSION == ATJ2273S
#define USB_OTGIRQ         USB_BASE+0x01BC
#define USB_OTGSTATE       USB_BASE+0x01BD
#define USB_OTGCTRL        USB_BASE+0x01BE
#define USB_OTGSTATUS      USB_BASE+0x01BF
#define USB_OTGIEN         USB_BASE+0x01C0
#endif

#define USB_HCIN1MAXPCKL   USB_BASE+0x01E2
#define USB_HCIN1MAXPCKH   USB_BASE+0x01E3
#define USB_HCIN2MAXPCKL   USB_BASE+0x01E4
#define USB_HCIN2MAXPCKH   USB_BASE+0x01E5
#define USB_HCIN3MAXPCKL   USB_BASE+0x01E6
#define USB_HCIN3MAXPCKH   USB_BASE+0x01E7
#define USB_HCIN4MAXPCKL   USB_BASE+0x01E8
#define USB_HCIN4MAXPCKH   USB_BASE+0x01E9
#define USB_HCIN5MAXPCKL   USB_BASE+0x01EA
#define USB_HCIN5MAXPCKH   USB_BASE+0x01EB

/* 16-bit wide regs */
#define USB_OUT1STADDR     USB_BASE+0x0304
#define USB_OUT2STADDR     USB_BASE+0x0308
#define USB_OUT3STADDR     USB_BASE+0x030C
#define USB_OUT4STADDR     USB_BASE+0x0310
#define USB_OUT5STADDR     USB_BASE+0x0314
#define USB_IN1STADDR      USB_BASE+0x0344
#define USB_IN2STADDR      USB_BASE+0x0348
#define USB_IN3STADDR      USB_BASE+0x034C
#define USB_IN4STADDR      USB_BASE+0x0350
#define USB_IN5STADDR      USB_BASE+0x0354

#define USB_HCOUT0MAXPCK   USB_BASE+0x03E0 // < 16-bit wide
#define USB_HCOUT1MAXPCKL  USB_BASE+0x03E2
#define USB_HCOUT1MAXPCKH  USB_BASE+0x03E3
#define USB_HCOUT2MAXPCKL  USB_BASE+0x03E4
#define USB_HCOUT2MAXPCKH  USB_BASE+0x03E5
#define USB_HCOUT3MAXPCKL  USB_BASE+0x03E6
#define USB_HCOUT3MAXPCKH  USB_BASE+0x03E7
#define USB_HCOUT4MAXPCKL  USB_BASE+0x03E8
#define USB_HCOUT4MAXPCKH  USB_BASE+0x03E9
#define USB_HCOUT5MAXPCKL  USB_BASE+0x03EA
#define USB_HCOUT5MAXPCKH  USB_BASE+0x03EB

/* Not declared by Owl, or have different meaning or position */
#define USB_USBEIRQ        USB_BASE+0x0400 // bits taken from ATS3603 open-adec: 0-WUVBUSEN, 1-WUIDEN, 2-WUDPEN, 3-?, 4-USBIRQ, 5-WUIRQ, 6-USBIRQEN, 7-WUIRQEN, However WUIRQEN == USBEIRQ_USBIRQ in Owl
#define USB_USBERESET      USB_BASE+0x0404 // 32-bit wide? might overlap 405?, bit 0 wait for USB reset completed after CMU_DEVRST toggling.
#define USB_REG_405        USB_BASE+0x0405 // bit 7 controls IRAM2
#define USB_VDCTRL         USB_BASE+0x0408 // this is PHY register ctl interface reg. first 4 bits represent part of register address, bit[4] pushes part of address to the PHY
#define USB_VDSTATUS       USB_BASE+0x0409 // this is PHY register value to set
#define USB_BKDOOR         USB_BASE+0x040B // bit 4 set during init (Owl: name of the bit - clk40m), bit 7 controls HS vs FS/LS modes.



#define LCD_BASE     0xB02A0000
#define LCD_CTRL0    LCD_BASE+0x0000  // seems same as for ATJ2259C DS except bit 31. From lcd.bin: LCD_CTRL0 = LCD_CTRL0 & 0x7ff8003f | 0x20081;
// EN=1, PS=same, DF=same, VOM=0b10(pixel data), PAD=0b00, CC_EVEN=0b000(RGB), CC_ODD=0b000(RGB) I/F=0b010(16-bit 565), FWCS=same, rest is remained, except bit 31 which is reserved.
#define LCD_SIZE     LCD_BASE+0x0004  // same as for ATJ2259C DS. From lcd.bin: LCD_SIZE = LCD_SIZE & 0xfc00fc00 | 0x1df031f; aka 800x480
#define LCD_STATUS   LCD_BASE+0x0008  // highly likely, same as for ATJ2259C DS.
#define LCD_TIMING0  LCD_BASE+0x000C  // same as for ATJ2259C DS. From lcd.bin: LCD_TIMING0 = LCD_TIMING0 & 0xffffff0f; // set all polarities to normal
#define LCD_TIMING1  LCD_BASE+0x0010  // same as for ATJ2259C DS. From lcd.bin: LCD_TIMING1 = 0x6313c6f; // panel timings HBP=0x6f(112), HFP=0x4f(80), HSPW=0x63(100);
#define LCD_TIMING2  LCD_BASE+0x0014  // same as for ATJ2259C DS. From lcd.bin: LCD_TIMING2 = 0x1302427; // panel timings VBP=0x27(40), VFP=0x24>>2(10), VSPW=0x13(20);
#define LCD_COLOR    LCD_BASE+0x0018  // same as for ATJ2259C DS. From lcd.bin: LCD_COLOR = 0xff0000; // blue
#define LCD_CPUCON   LCD_BASE+0x0020
#define LCD_CPUCOM   LCD_BASE+0x0024
/* desired pixel clock for 800+112+80+100 x 480+40+10+20 = 1092 x 550 = 600600
 * @60Hz -> 600600x60 => 36.036MHz
 * @50Hz -> 600600x50 => 30.030MHz
 */

#define UNKNOWN_BASE   0xB02C0000 // sound related, might be HDMI, SPDIF, TVOUT?
#define UNKNOWN_REG_5C UNKNOWN_BASE+0x005C
#define UNKNOWN_REG_D8 UNKNOWN_BASE+0x00D8

#define DE_BASE      0xB02F0000
#define DE_ENABLE    DE_BASE+0x0000 // bit[0] - maybe IRQ from DE itself?, bits[5:4] - ?one of them is LCD_PRE, another one is TVOUT_PRE?, other bits seems unused
/*
 * usage in fb.bin:
 *  DE_ENABLE = 0; // DE_reset
 *  DE_ENABLE = DE_ENABLE & 0xffffffdf | 1;
 *  DE_ENABLE = DE_ENABLE & 0xffffffcf | 1;
 *  DE_ENABLE |= 0x31; // DE_start
 *
 * 2279 fb.ko:
 * DE_ENABLE = 0xdf;
 * DE_ENABLE = 1;
 * DE_ENABLE = 0xff;
 * DE_ENABLE = 0; //DE_reset
 *
 * DE_ENABLE[0] - enables the DE itself
 * DE_ENABLE[4] - maybe TVOUT output enable
 * DE_ENABLE[5] - enables LCD output
 *
 * keeps bits 0xc0000007
 */

#define DE_SIZE      DE_BASE+0x0004
/*
 * usage in fb.bin: (DE_set_size only)
 * DE_SIZE = (DE_SIZE & 0xf000f000) | (param_1[0x1e] << 0x10) | param_1[0x1d];
 * in 2279 fb.ko not modified
 *
 * DE_SIZE[11:0]   - width
 * DE_SIZE[27:16]  - height
 *
 * keeps bits 0x0fff0fff
 */
#define DE_STAT      DE_BASE+0x0008
/*
 * usage in fb.bin:
 * DE_STAT = 0xffffff;
 *
 * keeps bits 0x00ffffff
 */
#define DE_IF_CON    DE_BASE+0x000C // S500 name, bits[8:7], bits[6:5], bits[4:0] // highly likely pixel output format
/*
 * usage in fb.bin: (all in the DE_set_size)
 * DE_IF_CON &= 0xffffffe0;
 * DE_IF_CON |= 0x101;0x105;0x181;0x185;
 *
 * DE_IF_CON &= 0xfffffee0;
 * DE_IF_CON |= 0x81;0x85;
 *
 * DE_IF_CON &= 0xffffffe0;
 * DE_IF_CON |= 0x83;0x87;
 *
 * DE_IF_CON &= 0xffffffe0;
 * DE_IF_CON |= 0x00;0x02;0x22;0x42;
 *
 * 2279 fb.ko:
 * DE_IF_CON &= 0xfffffff3 | {0,4};
 * DE_IF_CON &= 0xfffffffc | {0,2};
 *
 * DE_IF_CON[1:0] - obscure
 * DE_IF_CON[3:2] - obscure
 * DE_IF_CON[8:4] - obscure
 *
 * keeps bits 0x000001ff
 */
#define DE_LCD_CTL    DE_BASE+0x0010 // bit[12], bits[8:5]
/*
 * usage in fb.bin:
 * DE_LCD_CTL = DE_LCD_CTL & 0xfffffff0 | 9;
 * DE_LCD_CTL &= BIT(12);
 * DE_LCD_CTL |= BIT(12);
 *
 * DE_LCD_CTL &= 0xfffffe1f;
 * DE_LCD_CTL |= 0x18;0x38;0x98;0xb8;
 *
 * 2279 fb.ko: // calls PLANE0 "subtitle"
 * DE_LCD_CTL &= 0xffffff9f;
 * DE_LCD_CTL &= 0xfffffffe | {0,1};
 * DE_LCD_CTL &= 0xfffffe1f | {0x18,0x38,0x98,0xb8};
 *
 * DE_LCD_CTL[2:0] - enable bg planes
 * DE_LCD_CTL[3]   - enable overlay plane
 * DE_LCD_CTL[7:4] - unknown, not affect background planes
 * DE_LCD_CTL[12]  - unknown, not affect background planes
 *
 * keeps bits 0x000035ff
 */
#define DE_PLANE0_SIZE DE_BASE+0x0020
#define DE_PLANE1_SIZE DE_BASE+0x0024
#define DE_PLANE2_SIZE DE_BASE+0x0028
#define DE_OVL_SIZE    DE_BASE+0x002C
/*
 * usage in fb.bin:
 * DE_PLANE0_SIZE = var1 << 0x10 | var2;
 * DE_PLANE0_SIZE = 0x800080; // 128x128, no reference in code
 *
 * DE_OVL_SIZE = 0x200080; // DE_reset
 * DE_OVL_SIZE = var1 << 0x10 | var2;
 *
 *
 * DE_PLANEx_SIZE[10:0]   - width, shall be equal to DE_SIZE width
 * DE_PLANEx_SIZE[26:16]  - height, seems not affect picture
 *
 * DE_OVL_SIZE[10:0]   - width, TODO make it working
 * DE_OVL_SIZE[26:16]  - height, TODO make it working
 *
 * keep bits 0x07ff07ff
 */
#define DE_PLANE0_POS  DE_BASE+0x0030
#define DE_PLANE1_POS  DE_BASE+0x0034
#define DE_PLANE2_POS  DE_BASE+0x0038
#define DE_OVL_POS     DE_BASE+0x003C
/*
 * usage in fb.bin:
 * DE_PLANE0_POS = 0x80; // no reference
 * DE_PLANE0_POS = var1 << 0x10 | var2;
 *
 * DE_OVL_POS = 0x800000; // DE_reset
 * DE_OVL_POS = var1 << 0x10 | var2;
 *
 *
 * DE_PLANEx_POS[10:0]   - pos_x, not affect picture
 * DE_PLANEx_POS[26:16]  - pos_y, setting enabled planes at the same pos seems unpredicted
 * the plane will be drawn from pos_y to next (higher) enabled plane pos_y
 * or to the end of displayed area.
 *
 * DE_OVL_POS[11:0]   - pos_x, TODO make it working
 * DE_OVL_POS[26:16]  - pos_y, TODO make it working
 *
 * PLANEx keep bits 0x07ff07ff
 * OVL keeps bits   0x07ff0fff
 *
 */
#define DE_PLANE0_CFG  DE_BASE+0x0040
#define DE_PLANE1_CFG  DE_BASE+0x0044
#define DE_PLANE2_CFG  DE_BASE+0x0048
#define DE_OVLP_CFG    DE_BASE+0x004C
/*
 * usage in fb.bin:
 * DE_PLANE0_CFG &= 0xfff8efff;
 * DE_PLANE0_CFG |= 0xc0000;0xd0000;0xe0000;0xf0000;
 * DE_PLANE0_CFG = DE_PLANE0_CFG & 0xffffff00 | 0x100; // no reference
 *
 * DE_OVLP_CFG = 0x201ff;
 * DE_OVLP_CFG = 0x001ff;
 * DE_OVLP_CFG = 0x301ff;
 * DE_OVLP_CFG = 0x101ff; chiprev == 9
 * DE_OVLP_CFG = 0x701ff; chiprev == 9
 * DE_OVLP_CFG = DE_OVLP_CFG & 0xfff8ff00 | 0x20100;
 *
 * DE_PLANEx_CFG[8:0]   - unknown, picture seems unaffected, looks like global alpha blending with enable bit 8
 * DE_PLANEx_CFG[12]    - unknown, picture seems unaffected
 * DE_PLANEx_CFG[13]    - vertical flip, fb address should point to the last (intended to be visible) line then.
 * DE_PLANEx_CFG[20:16] - unknown, have to be set to 0b00100 for normal background drawing and 0b01100 is 2x zoomin
 *                        others seems miss proper colors
 *
 * DE_OVLP_CFG[8:0]   - unknown, TODO make it working
 * DE_OVLP_CFG[13:12] - unknown, TODO make it working
 * DE_OVLP_CFG[18:16] - unknown, TODO make it working
 *
 * PLANE0 keeps bits 0x001f31ff
 * PLANE1 keeps bits 0x001f33ff
 * PLANE2 keeps bits 0x001f31ff
 * OVLP   keeps bits 0x000731ff
 */
#define DE_PLANE0_BA    DE_BASE+0x0050
#define DE_PLANE1_BA    DE_BASE+0x0054
#define DE_PLANE2_BA    DE_BASE+0x0058
/*
 * usage in fb.bin:
 * DE_PLANE0_BA = framebuffer_memory_start_addr;
 *
 * DE_PLANEx_BA[27:0] - framebuffer physical address.
 *
 * keep bits 0x0fffffff
 */
#define DE_OVL_BA0   DE_BASE+0x0060 // framebuffer pointer for overlay plane 0
/*
 * DE_OVL_BA0 = framebuffer_planeY_memory_start_addr;
 *
 * DE_OVL_BA0[27:0] - framebuffer physical address, always set (for RGB its RGB, for YUV its Y), TODO make it work
 *
 * keeps bits 0x0fffffff
 */
#define DE_OVL_BA1UV DE_BASE+0x0064 // framebuffer pointer for overlay plane 1
/*
 * DE_OVL_BA1UV = framebuffer_planeUV_memory_start_addr;
 *
 * DE_OVL_BA1UV[27:0] - framebuffer physical address U or UV part, set for YUV only, TODO make it work
 *
 * keeps bits 0x0fffffff
 */
#define DE_OVL_BA2V  DE_BASE+0x0068 // framebuffer pointer for overlay plane 2
/*
 * DE_OVL_BA2V = framebuffer_planeV_memory_start_addr;
 *
 * DE_OVL_BA2V[27:0] - framebuffer physical address V part, set for YUV only when BA1UV is U part, TODO make it work
 *
 * keeps bits 0x0fffffff
 */
#define DE_OVL_BA3   DE_BASE+0x006C // maybe a framebuffer base for chiprev == 9
/*
 * DE_REG_6C = param_1; chiprev == 9
 *
 * keeps bits 0x0fffffff
 */
#define DE_PLANE0_STRD DE_BASE+0x0070
#define DE_PLANE1_STRD DE_BASE+0x0074
#define DE_PLANE2_STRD DE_BASE+0x0078
/*
 * usage:
 * DE_PLANE0_DS = param_1;
 * DE_PLANE0_DS = param_1 >> 1;
 *
 * DE_PLANEx_DS[11:0] - unknown, maybe line stride, shall be DE_SIZE.width / 2
 *
 * keep bits 0x00000fff
 */
#define DE_OVL_STRD    DE_BASE+0x007C
/*
 * DE_OVL_STRD = val >> 1;
 * DE_OVL_STRD = val >> 2 | (val >> 3) << 0xb | (val >> 3) << 0x15;
 * DE_OVL_STRD = val >> 2 | (val >> 2) << 0xb;
 *
 * DE_OVL_STRD = val | val << 8 | val << 0x10 | val << 0x18; // chiprev == 9
 *
 * DE_OVL_STRD[10:0]  - looks like line stride for Y plane in YUV mode for RGB its work as for PLANEx strides, TODO make it work
 * DE_OVL_STRD[20:11] - looks like line stride for U/UV plane in YUV modes, 0 for RGB, TODO make it work
 * DE_OVL_STRD[30:21] - looks like line stride for V plane in YUV mode, 0 for RGB and 2-plane YUV, TODO make it work
 *
 * keeps bits 0xffffffff
 */
#define DE_REG_80    DE_BASE+0x0080 // keeps bits 0x00ffffff, maybe a status
#define DE_REG_84    DE_BASE+0x0084 // keeps bits 0x00ffffff, maybe a status
#define DE_REG_88    DE_BASE+0x0088 // keeps bits 0x0000003f
#define DE_OVL_CFG   DE_BASE+0x00D0
/*
 * DE_REG_D0 = DE_REG_D0 & 0xfffffff8 | 5;
 * DE_REG_D0 &= 0xfffffff8;
 *
 * DE_OVL_CFG[2:0] // highly likely it is pixel format for overlay
 * S500 has:
 * 0 - RGB16, BGR16
 * 1 - ARGB32, RGBA32, RGBX32
 * 2 - NU21, NV12
 * 3 - NV21, YU12
 * 4 - ARGB16, ABGR16
 * 5 - ABGR32, BGRA32, XBGR32
 *
 * keeps bits 0x00000007
 */
#define DE_OVL_ISIZE  DE_BASE+0x00D4 // overlay input size
/*
 * usage:
 * DE_REG_D4 = 0x200080;
 * DE_REG_D4 = h << 0x10 | w;
 *
 * DE_OVL_ISIZE[10:0]   - width
 * DE_OVL_ISIZE[26:16]  - height
 *
 * keeps bits 0xf7fff7ff
 */

/* scaling coefficients, keep all bits */
/*                                      zoomin (orig < display) zoomout (orig >= display) */
#define DE_OVL_SCOEF0 DE_BASE+0x00E0 // DE_REG_E0 = 0x00004000; DE_REG_E0 = 0x0102010;
#define DE_OVL_SCOEF1 DE_BASE+0x00E4 // DE_REG_E4 = 0xff093efa; DE_REG_E4 = 0x2121e0e;
#define DE_OVL_SCOEF2 DE_BASE+0x00E8 // DE_REG_E8 = 0xfd1339f7; DE_REG_E8 = 0x4141c0c;
#define DE_OVL_SCOEF3 DE_BASE+0x00EC // DE_REG_EC = 0xfa1e31f7; DE_REG_EC = 0x6161a0a;
#define DE_OVL_SCOEF4 DE_BASE+0x00F0 // DE_REG_F0 = 0xf82828f8; DE_REG_F0 = 0x8181808;
#define DE_OVL_SCOEF5 DE_BASE+0x00F4 // DE_REG_F4 = 0xf7311efa; DE_REG_F4 = 0xa1a1606;
#define DE_OVL_SCOEF6 DE_BASE+0x00F8 // DE_REG_F8 = 0xf73913fd; DE_REG_F8 = 0xc1c1404;
#define DE_OVL_SCOEF7 DE_BASE+0x00FC // DE_REG_FC = 0xfa3e09ff; DE_REG_FC = 0xe1e1202;

#define DE_OVL_OSIZE  DE_BASE+0x0100 // overlay output size
/*
 * DE_REG_100 = 0x200080; // DE_reset
 * DE_REG_100 = h << 0x10 | w;
 *
 * DE_OVL_OSIZE[11:0]   - width
 * DE_OVL_OSIZE[26:16]  - height
 *
 * keeps bits 0x07ff0fff
 */
#define DE_OVL_SR     DE_BASE+0x0104 // overlay scaling ratio
/*
 * DE_REG_104 = 0x20002000; // DE_reset, looks like 1.0x1.0 scaling factors
 * DE_REG_104 = (isize.h * 8192) / osize.h << 0x10 | (isize.w * 8192) / osize.w;
 *
 * keeps bits 0xffffffff
 */

#define DE_REG_110   DE_BASE+0x0110 // keeps bits 0x000000ff
#define DE_REG_114   DE_BASE+0x0114 // keeps bits 0x0000000f
#define DE_REG_118   DE_BASE+0x0118 // keeps bits 0x0000000f
#define DE_REG_11C   DE_BASE+0x011C // keeps bits 0x000001ff
/*
 * DE_REG_11C = 0x12; // DE_reset
 */
#define DE_REG_120   DE_BASE+0x0120 // ? = ? & 0xffffff9f | 0x20; ? |= 8 ;;; bits[6:5], bit[3]
/*
 * DE_REG_120 = DE_REG_120 & 0xffffff9f | 0x20; // DE_reset
 * DE_REG_120 |= 8; // during framebuffer init
 *
 * DE_REG_120 = DE_REG_120 & 0xffffff9f | 0x00;0x20;0x40; // no reference
 *
 * keeps bits 0x0000007f
 */
#define DE_REG_124   DE_BASE+0x0124 // kind of status (0x44, 0x04 and 0x00 observed)
#define DE_REG_128   DE_BASE+0x0128 // ? = (uVar1 - param_1[0x22]) * 0x10000;;; bits[31?:16]
/*
 * DE_REG_128 = var * 0x10000; // during framebuffer init
 *
 * keeps bits 0x07ff07ff
 */

#endif


/** TABLE 1
 * mfp.bin/.ko subsystems:
 * ID                 Name       Reset Reg(s)   Reset bit(s)  Clock Gate Reg  Clock Gate Bit   Pin configuration info
 * 0                  NOR        CMU_DEVRST     1             CMU_DEVCLKEN    0              <<< Won't respond on USB when disabled 0xb4080000
 * 1                  AE         CMU_DEVRST     4             CMU_DEVCLKEN    1
 * 2                  DE         CMU_DEVRST     31            CMU_DEVCLKEN    2
 * 3                  LCD        CMU_DEVRST     28            and so on
 * 4                  SRAMOC     N/A               (SRAM On Chip)
 * 5                  DDRC       CMU_DEVRST     0  (DDR Controller clock)
 * 6                  DDRM       N/A               (DDR Memory clock)
 * 7                  VE         CMU_DEVRST     15 (Video Engine?)
 * 8                  DMA        CMU_DEVRST     3
 * 9                  NAND       CMU_DEVRST     5
 * 10                 VIN        CMU_DEVRST     8 (Camera?)
 * 11                 SDMMC0     CMU_DEVRST     6
 * 12                 CVBS       CMU_DEVRST     12 && 10 (TV encoder)
 * 13                 USB        CMU_DEVRST     9
 * 14                 GPU        CMU_DEVRST     11
 * 15                 SDMMC1     CMU_DEVRST     7 (& 6 BROM)
 * 16                 IRC        N/A (What does IRC mean? Infrared?)
 * 17                 DAC        CMU_DEVRST     21
 * 18                 ADC        CMU_DEVRST     22
 * 19                 TP         CMU_DEVRST     23
 * 20                 -          N/A
 * 21                 I2S        N/A
 * 22                 -          N/A
 * 23                 I2C        CMU_DEVRST     27
 * 24                 YPbPr(YUV) N/A
 * 25                 Keypad     CMU_DEVRST     29
 * 26                 GPIO       CMU_DEVRST     30
 * 27                 OTG        CMU_DEVRST     14
 * 28                 MS         CMU_DEVRST     2
 * 29                 HANTRO     CMU_DEVRST     20
 * 30                 HDMI       CMU_DEVRST     13
 * 31                 -          N/A                          CMU_DEVCLKEN    31
 *
 * 32                 SPI0       CMU_DEVRST1    0             CMU_DEVCLKEN1   0
 * 33                 SPI1       CMU_DEVRST1    1             CMU_DEVCLKEN1   1         !!! according to BROM CMU_DEVRST 18
 * 34                 -          N/A                          CMU_DEVCLKEN1   2
 * 35                 UART0      CMU_DEVRST1    3             and so on
 * 36                 UART1      CMU_DEVRST1    4
 * 37                 -          N/A
 * 38                 -          N/A
 * 39                 -          N/A
 * 40                 PWM0       N/A
 * 41                 PWM1       N/A
 * 42                 PWM2       N/A
 * 43                 PWM3       N/A
 * 44                 -          N/A
 * 45                 -          N/A
 * 46                 -          N/A
 * 47                 -          N/A
 * 48                 -          N/A
 * 49                 -          N/A
 * 50                 -          N/A
 * 51                 -          N/A
 * 52                 -          N/A
 * 53                 -          N/A
 * 54                 -          N/A
 * 55                 -          N/A
 * 56                 -          N/A
 * 57                 -          N/A
 * 58                 -          N/A
 * 59                 -          N/A
 * 60                 -          N/A
 * 61                 -          N/A
 * 62                 -          N/A
 * 63                 -          N/A                          CMU_DEVCLKEN1   31
 *
 * 64                 SLCD       CMU_DEVRST     28
 * 65                 JTAG       N/A
 * 66                 SPDIF      N/A
 * 67                 SIRQ_1     N/A
 * 68                 RTC        N/A
 * 69                 -          N/A
 *
 *
 *
 * TABLE 2
 * GPIO to alternate pin config map.
 * MFP_CTL0: NFCA, NFWR, BTLCD, LCDDHL aren't GPIOs
 * MFP_CTL1: TEST, MFEN aren't GPIOs
 * MFP_CTL2: not used on ATJ2273
   GPIOA0  -> MFP_CTL0[0x10] -> { NFDM,   2 bits }
   GPIOA1  -> MFP_CTL1[0x15] -> { SIRQ1,  1 bit }
   GPIOA2  -> MFP_CTL0[0x00] -> { NFCEB0, 2 bits }
   GPIOA3  -> MFP_CTL0[0x02] -> { NFCEB1, 2 bits }
   GPIOA4  -> MFP_CTL0[0x04] -> { NFCEB2, 2 bits }
   GPIOA5  -> MFP_CTL0[0x06] -> { NFCEB3, 2 bits }
   GPIOA6  -> MFP_CTL1[0x10] -> { I2SD1,  2 bits }
   GPIOA7  -> MFP_CTL1[0x12] -> { I2SD2,  2 bits }
   GPIOA8  -> MFP_CTL0[0x0c] -> { NFRB0,  1 bit  }
   GPIOA9  -> MFP_CTL0[0x0d] -> { NFRB1,  1 bit  }
   GPIOA10 -> MFP_CTL0[0x0e] -> { NFDLH,  2 bits }
   GPIOA11 -> MFP_CTL0[0x0e] -> { NFDLH,  2 bits }
   GPIOA12 -> MFP_CTL0[0x18] -> { SD0DH,  3 bits }
   GPIOA13 -> MFP_CTL0[0x18] -> { SD0DH,  3 bits }
   GPIOA14 -> MFP_CTL0[0x18] -> { SD0DH,  3 bits }
   GPIOA15 -> MFP_CTL0[0x18] -> { SD0DH,  3 bits }
   GPIOA16 -> MFP_CTL0[0x0e] -> { NFDLH,  2 bits }
   GPIOA17 -> MFP_CTL0[0x0e] -> { NFDLH,  2 bits }
   GPIOA18 -> MFP_CTL0[0x12] -> { SD0_CLKA, 1 bit  }
   GPIOA19 -> MFP_CTL0[0x14] -> { SD0_CMD,  2 bits }
   GPIOA20 -> MFP_CTL0[0x16] -> { SD0DL,  2 bits }
   GPIOA21 -> MFP_CTL0[0x16] -> { SD0DL,  2 bits }
   GPIOA22 -> MFP_CTL0[0x16] -> { SD0DL,  2 bits }
   GPIOA23 -> MFP_CTL0[0x16] -> { SD0DL,  2 bits }
   GPIOA24 -> MFP_CTL1[0x1d] -> { UART0TRX, 2 bits }
   GPIOA25 -> MFP_CTL1[0x1d] -> { UART0TRX, 2 bits }
   GPIOA26 -> MFP_CTL1[0x14] -> { LCDBT,  1 bit }
   GPIOA27 -> MFP_CTL1[0x14] -> { LCDBT,  1 bit }
   GPIOA28 -> MFP_CTL1[0x00] -> { LCDUART0, 2 bits }
   GPIOA29 -> MFP_CTL1[0x00] -> { LCDUART0, 2 bits }
   GPIOA30 -> MFP_CTL1[0x0d] -> { I2C,  2 bits }
   GPIOA31 -> MFP_CTL1[0x0d] -> { I2C,  2 bits }

   GPIOB0  -> MFP_CTL0[0x1b] -> { SD1_CLKA, 1 bit }
   GPIOB1  -> MFP_CTL0[0x1c] -> { SD1_CMD,  1 bit }
   GPIOB2  -> MFP_CTL0[0x1d] -> { BT,  1 bit }
   GPIOB3  -> MFP_CTL0[0x1d] -> { BT,  1 bit }
   GPIOB4  -> MFP_CTL0[0x1d] -> { BT,  1 bit }
   GPIOB5  -> MFP_CTL0[0x1d] -> { BT,  1 bit }
   GPIOB6  -> MFP_CTL1[0x16] -> { BTD, 2 bits }
   GPIOB7  -> MFP_CTL1[0x16] -> { BTD, 2 bits }
   GPIOB8  -> MFP_CTL0[0x1d] -> { BT,  1 bit }
   GPIOB9  -> MFP_CTL0[0x1d] -> { BT,  1 bit }
   GPIOB10 -> MFP_CTL0[0x1d] -> { BT,  1 bit }
   GPIOB11 -> MFP_CTL0[0x1d] -> { BT,  1 bit }
   GPIOB12 -> MFP_CTL0[0x1d] -> { BT,  1 bit }
   GPIOB13 -> MFP_CTL0[0x1d] -> { BT,  1 bit }
   GPIOB14 -> MFP_CTL1[0x08] -> { SPI0CKD0, 2 bits }
   GPIOB15 -> MFP_CTL1[0x0a] -> { SPI0SSDI, 2 bits }
   GPIOB16 -> MFP_CTL1[0x08] -> { SPI0CKD0, 2 bits }
   GPIOB17 -> MFP_CTL1[0x0a] -> { SPI0SSDI, 2 bits }
   GPIOB18 -> MFP_CTL1[0x02] -> { SPI1CKD0, 2 bits }
   GPIOB19 -> MFP_CTL1[0x04] -> { SPI1SS,   2 bits }
   GPIOB20 -> MFP_CTL1[0x02] -> { SPI1CKD0, 2 bits }
   GPIOB21 -> MFP_CTL1[0x06] -> { SPI1MISO, 2 bits }
   GPIOB22 -> MFP_CTL1[0x0f] -> { I2SCLKD0, 1 bit }
   GPIOB23 -> MFP_CTL1[0x0f] -> { I2SCLKD0, 1 bit }
   GPIOB24 -> MFP_CTL1[0x0f] -> { I2SCLKD0, 1 bit }
   GPIOB25 -> MFP_CTL1[0x0f] -> { I2SCLKD0, 1 bit }
   GPIOB26 -> MFP_CTL1[0x18] -> { KSINOUT, 1 bit }
   GPIOB27 -> MFP_CTL1[0x18] -> { KSINOUT, 1 bit }
   GPIOB28 -> MFP_CTL1[0x19] -> { KSIN2,   2 bit }
   GPIOB29 -> MFP_CTL1[0x1b] -> { KSIN3,   2 bit }
   GPIOB30 -> MFP_CTL1[0x18] -> { KSINOUT, 1 bit }
   GPIOB31 -> MFP_CTL1[0x18] -> { KSINOUT, 1 bit }

 *
 */
