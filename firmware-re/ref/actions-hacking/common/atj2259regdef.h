#ifndef ATJ2259REGDEF_H
#define ATJ2259REGDEF_H

#include <stdint.h>
#include <stddef.h>

#define REG8(reg_addr)  (*((volatile uint8_t *)(reg_addr)))
#define REG16(reg_addr) (*((volatile uint16_t *)(reg_addr)))
#define REG32(reg_addr) (*((volatile uint32_t *)(reg_addr)))
#define BIT(x)          (1U << (x))

#define PMU_BASE     0xB0000000
#define PMU_CTL      PMU_BASE+0x0000
#define PMU_LRADC    PMU_BASE+0x0004
#define PMU_CHG      PMU_BASE+0x0008
#define PMU_USBPDR   PMU_BASE+0x0040

#define CMU_BASE     0xB0010000
#define CMU_COREPLL  CMU_BASE+0x0000
#define CMU_DSPPLL   CMU_BASE+0x0004
#define CMU_AUDIOPLL CMU_BASE+0x0008
#define CMU_BUSCLK   CMU_BASE+0x000C // NB: APB parent is AHB, AHB parent is CPU, CPU parent is Core PLL
#define CMU_SDRCLK   CMU_BASE+0x0010
#define CMU_NANDCLK  CMU_BASE+0x0018
#define CMU_SDCLK    CMU_BASE+0x001C
#define CMU_MHACLK   CMU_BASE+0x0020
#define CMU_UART1CLK CMU_BASE+0x0028
#define CMU_UART2CLK CMU_BASE+0x002C
#define CMU_DMACLK   CMU_BASE+0x0030
#define CMU_FMCLK    CMU_BASE+0x0034
#define CMU_MCACLK   CMU_BASE+0x0038
#define CMU_LCDCLK   CMU_BASE+0x0040
// CMU_LCDCLK tunes pixel clock, has the following fields
// EN[6] 1 enable clock, 0 disable
// PREDIV[5:4] 00 - /1 , 01 - /2, 10 - /3, 11 - /4
// DIV[3:0] 0000 - /1 ... 1111 - /16

#define CMU_DEVCLKEN CMU_BASE+0x0080  // bit 3 LCD controller
#define CMU_DEVRST   CMU_BASE+0x0084
/*
 * CMU_DEVRST[0]     SDRAM
 * CMU_DEVRST[2:1]   ?
 * CMU_DEVRST[3]     DMAC
 * CMU_DEVRST[4]     ?
 * CMU_DEVRST[5]     NAND
 * CMU_DEVRST[6]     SDMMC
 * CMU_DEVRST[7]     MHA
 * CMU_DEVRST[8]     BT
 * CMU_DEVRST[9]     USB
 * CMU_DEVRST[10]    SPI (225x's SPI - 28)
 * CMU_DEVRST[11]    YUV
 * CMU_DEVRST[12]    TVEC
 * CMU_DEVRST[13]    IRAM (DSPMEM)
 * CMU_DEVRST[14]    OTG
 * CMU_DEVRST[16:15] ?
 * CMU_DEVRST[17]    PMU
 * CMU_DEVRST[18]    RTC
 * CMU_DEVRST[19]    INTC
 * CMU_DEVRST[20]    DSPC
 * CMU_DEVRST[21]    DAC
 * CMU_DEVRST[22]    ADC
 * CMU_DEVRST[23]    ?
 * CMU_DEVRST[24]    SPDIF
 * CMU_DEVRST[25]    ?
 * CMU_DEVRST[26]    UART
 * CMU_DEVRST[27]    I2C
 * CMU_DEVRST[28]    ? (SPI ?)
 * CMU_DEVRST[29]    KEYSCAN
 * CMU_DEVRST[30]    GPIO & MFP
 * CMU_DEVRST[31]    ?
 */

#define RTC_BASE     0xB0018000
#define RTC_CTL      RTC_BASE+0x0000
#define RTC_DHMS     RTC_BASE+0x0004
#define RTC_YMD      RTC_BASE+0x0008
#define RTC_DHMSALM  RTC_BASE+0x000C
#define RTC_YMDALM   RTC_BASE+0x0010
#define RTC_WDCTL    RTC_BASE+0x0014
#define RTC_T0CTL    RTC_BASE+0x0018
#define RTC_T0       RTC_BASE+0x001C
#define RTC_T1CTL    RTC_BASE+0x0020
#define RTC_T1       RTC_BASE+0x0024

#define INTC_BASE    0xB0020000
#define INTC_PD      INTC_BASE+0x0000     // bit27 LCD
#define INTC_MSK     INTC_BASE+0x0004
#define INTC_CFG0    INTC_BASE+0x0008
#define INTC_CFG1    INTC_BASE+0x000C
#define INTC_CFG2    INTC_BASE+0x0010
#define INTC_EXTCTL  INTC_BASE+0x0014

#define SRAMOC_BASE  0xB0030000
#define SRAMOC_CTL   SRAMOC_BASE+0x0000

#define DSP_BASE     0xB0050000
#define DSP_HDR0     DSP_BASE+0x0000
#define DSP_HDR1     DSP_BASE+0x0004
#define DSP_HDR2     DSP_BASE+0x0008
#define DSP_HDR3     DSP_BASE+0x000C
#define DSP_HDR4     DSP_BASE+0x0010
#define DSP_HDR5     DSP_BASE+0x0014
#define DSP_HSR6     DSP_BASE+0x0018
#define DSP_HSR7     DSP_BASE+0x001C
#define DSP_CTL      DSP_BASE+0x0020

#define DMA_BASE     0xB0060000
#define DMA_CTL      DMA_BASE+0x0000
#define DMA_IRQEN    DMA_BASE+0x0004
#define DMA_IRQPD    DMA_BASE+0x0008

#define DMACHAN(x)     (DMA_BASE+0x0100 + 0x20 * (x))
#define DMACH_MODE(x)  DMACHAN(x)+0x00
#define DMACH_SRC(x)   DMACHAN(x)+0x04
#define DMACH_DST(x)   DMACHAN(x)+0x08
#define DMACH_CNT(x)   DMACHAN(x)+0x0C
#define DMACH_REM(x)   DMACHAN(x)+0x10
#define DMACH_CMD(x)   DMACHAN(x)+0x14
/*
 * DMACH_CMD[0]    - start/stop
 * DMACH_CMD[1]    - pause/resume
 */

#define SDR_BASE     0xB0070000
#define SDR_CTL      SDR_BASE+0x0000
#define SDR_ADDRCFG  SDR_BASE+0x0004 // obscure, not used
/*
 * SDR_CTL[1:0]   - TYPE (same as ATJ2135) 0 works, 1 not as expected.
 * SDR_CTL[6:4]   - CAP (same as ATJ2135) 0b011 works as expected (0b110 not works)
 * SDR_CTL[7]     - DURA (same as ATJ2135) always 0 - absent DUAL SDRAM port, however it have to be present or there is 1 port with 32-bit bus?
 * SDR_CTL[9:8]   - BUSW (same as ATJ2135) 1 works, 0,2,3 not.
 * SDR_CTL[14:12] - PRIO (same as ATJ2135) Access priority for DMA channels 4-7
 * Table of prority comparing to CPU:
 * value|DMA chan priority higher(H)/lower(L)/unknown(?)
 *      |4567
 *     0|L???
 *     1|HL??
 *     2|HL??
 *     3|HHL?
 *     4|??L?
 *     5|??HL
 *     6|???L
 *     7|???H
 *
 * SDR_CTL[17:16] - VPDET (same as ATJ2135), detected as 0b11 (3V3)
 * SDR_CTL[19:18] - PADDRV it tries to work even with 1.8V! but works only with reserved 0b10 and expected 0b11
 * SDR_CTL[20]    - VPDE  (same as ATJ2135) enables VPDET
 */
#define SDR_EN       SDR_BASE+0x0008
/*
 * SDR_EN[0]    - enables SDRAM (controller? DRAM?)
 * SDR_EN[31:1] - kept but no function
 */
#define SDR_CMD      SDR_BASE+0x000c
#define SDR_STAT     SDR_BASE+0x0010 // bit[0] init complete, rest reserved
#define SDR_RFSH     SDR_BASE+0x0014
#define SDR_MODE     SDR_BASE+0x0018
/*
 * reflects SDRAM mode register in bits 12..0.
 * SDR_MODE[2:0]     - Burst Length. default 3 (aka 8). 0,1,4,5,6,7 don't work. 2 works (same perf). Looks like CL.
 * SDR_MODE[3]       - Burst Type. default 0 (sequential).
 * SDR_MODE[6:4]     - CAS latency. default 3 (aka CL3). 0, 2 works (same perf). 1 don't work.
 * SDR_MODE[8:7]     - memory side reserved
 * SDR_MODE[9]       - Write Burst Length. default 0 (burst).
 * SDR_MODE[12:10]   - memory side reserved
 * -- bits below aren't related to mode register of SDRAM chip.
 * SDR_MODE[15:13]   - Bank Address, must be 0 for SDRAM.
 * SDR_MODE[31:16]   - controller side reserved
 */

#define SDR_REG_30   SDR_BASE+0x0030
/*
 * looks like it contains various cycles/paramaters of SDRAM
 * with 0x00000000 it works but slowly
 * default is 0xb0db9394 (brec.bin) for PC100
 * best for PC120 at the moment: 0x90519100
 *
 * tRAS = 42, for PC100 it is 4 or 5
 * tRCD = 18, for PC100 it is 2
 * tRP  = 18, for PC100 it is 2
 * tWR  = 2 (= tRDL)
 * tRAS positions: [3:0]
 *
 */

#define SDR_REG_34   SDR_BASE+0x0034 // meaning unknown, set to 0
#define SDR_REG_3C   SDR_BASE+0x003C
/*
 * SDR_REG_3C[1:0]   - 0b10 - normal working mode, 0b11  maybe also working, but for other type of SDRAM.
 *
 */

#define SPI_BASE     0xB0080000

#define SD_BASE      0xB00B0000
#define SD_EN        SD_BASE+0x0000  /* looks compatible to owl sdmmc (bits are matched by driver disasm) */
#define SD_CTL       SD_BASE+0x0004  /* response expectations are here: 0x81 0x83 0x84 0x85 0xb1 also 0x0f (to break txn?) */
#define SD_STATE     SD_BASE+0x0008  /* looks like status, checked bits by driver are 4 and 0 (pos match by owl) !!! also checked bit 7 (no match) also checked bit 1 in card_read_bytes */
#define SD_FIFOCTL   SD_BASE+0x000C  /* driver sets it to 0x54 on init, 0x50 on read_multi&card_read_bytes, readback for printf, 0x54 on card_disable, 0x150 in mmc_xbitwidth_is_supported also bits 9&3 are checked */
#define SD_CMD       SD_BASE+0x0010
#define SD_ARG       SD_BASE+0x0014
#define SD_RSPBUF0   SD_BASE+0x0018
#define SD_RSPBUF1   SD_BASE+0x001C
#define SD_RSPBUF2   SD_BASE+0x0020
#define SD_RSPBUF3   SD_BASE+0x0024
#define SD_RSPBUF4   SD_BASE+0x0028
#define SD_DAT       SD_BASE+0x002C  /* used in mmc_xbit_width_is_support and in dma setup */
#define SD_BLK_SIZE  SD_BASE+0x0030  /* set to 512 */
#define SD_BLK_NUM   SD_BASE+0x0034  /* set to 1 */

#define USB_BASE           0xB00E0000 /* names aligned to Owl driver */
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

#define USB_OTGIRQ         USB_BASE+0x01BC
#define USB_OTGSTATE       USB_BASE+0x01BD
#define USB_OTGCTRL        USB_BASE+0x01BE
#define USB_OTGSTATUS      USB_BASE+0x01BF
#define USB_OTGIEN         USB_BASE+0x01C0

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
#define USB_VDCTRL         USB_BASE+0x0408 // this is PHY register ctl interface reg. first 4 bits represent part of register address, bit[4] pushes part of address to the PHY
#define USB_VDSTATUS       USB_BASE+0x0409 // this is PHY register value to set

#define LCD_BASE     0xB00F8000
#define LCD_CTRL0    LCD_BASE+0x0000
#define LCD_SIZE     LCD_BASE+0x0004
#define LCD_STATUS   LCD_BASE+0x0008
#define LCD_TIMING0  LCD_BASE+0x000C
#define LCD_TIMING1  LCD_BASE+0x0010
#define LCD_TIMING2  LCD_BASE+0x0014
#define LCD_COLOR    LCD_BASE+0x0018
#define LCD_PWM      LCD_BASE+0x001C
#define LCD_FIFODAT  LCD_BASE+0x0028

#define DAC_BASE     0xB0100000
#define DAC_CTL      DAC_BASE+0x0000
#define DAC_FIFOCTL  DAC_BASE+0x0004
#define DAC_DAT      DAC_BASE+0x0008
#define DAC_DATDE    DAC_BASE+0x000C
#define DAC_ANALOG   DAC_BASE+0x0010
#define DAC_REG_14   DAC_BASE+0x0014

#define ADC_BASE     0xB0110000
#define ADC_CTL      ADC_BASE+0x0000
#define ADC_FIFOCTL  ADC_BASE+0x0004
#define ADC_DAT      ADC_BASE+0x0008
#define ADC_DEBUG    ADC_BASE+0x000C
#define ADC_ANALOG   ADC_BASE+0x0010

#define UART1_BASE   0xB0160000
#define UART1_CTL    UART1_BASE+0x0000
#define UART1_TXDAT  UART1_BASE+0x0008
#define UART1_STAT   UART1_BASE+0x000C

#define I2C1_BASE    0xB0180000
#define I2C2_BASE    0xB0180020

#define GPIO_BASE    0xB01C0000
#define GPIO_AOUTEN  GPIO_BASE+0x0000
#define GPIO_AINEN   GPIO_BASE+0x0004
#define GPIO_ADAT    GPIO_BASE+0x0008
#define GPIO_BOUTEN  GPIO_BASE+0x000C
#define GPIO_BINEN   GPIO_BASE+0x0010
#define GPIO_BDAT    GPIO_BASE+0x0014
#define GPIO_MFCTL0  GPIO_BASE+0x0018
#define GPIO_MFCTL1  GPIO_BASE+0x001C
#define GPIO_MFCTL2  GPIO_BASE+0x0020
#define GPIO_PAD_DRV GPIO_BASE+0x0088

#endif
