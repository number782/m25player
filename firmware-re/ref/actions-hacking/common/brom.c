#include "brom.h"
#include "cmu.h"
#include "timer.h"

#define BROM_chip_revision_major_addr REG8(0xbfc00012)
#define BROM_chip_revision_minor_addr REG8(0xbfc00008)

void BROM_enter_ADFU(void)
{
#if SOC_FAMILY(SOC_VERSION) == SOC_FAMILY_ATJ225x
    typedef void (*BROM_fn)(void);
    const uint32_t *BROM_ADFU_loc = (const uint32_t*)0xbfc05400;
    uint32_t *IRAM_ADFU_reloc = (uint32_t*)0xb4046a00;
    const unsigned int ADFU_sz = 8 * 1024 - 8;
    const BROM_fn BROM_ADFU = (BROM_fn)0xb4046a00;

    /* reset USB */
    REG32(CMU_DEVCLKEN) |= BIT(27) | BIT(13);
    delay(4096);
    REG32(CMU_DEVRST) &= ~BIT(9);
    delay(22);
    REG32(CMU_DEVRST) |= BIT(9);
    while (REG32(USB_USBERESET) & BIT(0))
        ;
    REG8(USB_USBCS) = 0x40;
    REG32(CMU_DEVCLKEN) &= ~(BIT(27) | BIT(13));

    /* memcpy */
    for (uint32_t i = 0; i < ADFU_sz / sizeof(uint32_t); i++)
        IRAM_ADFU_reloc[i] = BROM_ADFU_loc[i];

    BROM_ADFU();
#elif SOC_FAMILY(SOC_VERSION) == SOC_FAMILY_ATJ227x
    /* nothing to do, we have to just return.
     * But we have to make sure USB will work
     * afterwards, so get back to default
     * Core PLL clocks. */
    CMU_init(&cmu_default_config);
#endif
}

chip_revision_t BROM_get_chip_revision(void)
{
    chip_revision_t ret;
    ret.major = BROM_chip_revision_major_addr;
    ret.minor = BROM_chip_revision_minor_addr;
    return ret;
}
