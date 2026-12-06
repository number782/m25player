#ifndef ATJ_BROM_H
#define ATJ_BROM_H

#include "common.h"

/* At the moment I have 3 chips with the following identification:
 * SoC        Major:Minor
 * ATJ2259C      02:42
 * ATJ2273C      13:42
 * ATJ2273S      09:43
 */
#if SOC_FAMILY(SOC_VERSION) == SOC_FAMILY_ATJ225x

enum chip_revision_major {
    maybe_ATJ2259C = 0x02,
    /* TODO collect more data */
};

#elif SOC_FAMILY(SOC_VERSION) == SOC_FAMILY_ATJ227x

enum chip_revision_major {
    maybe_ATJ2273C = 0x13,
    maybe_ATJ2273S = 0x09,
    /* TODO collect more data */
};

#endif

struct chip_revision {
    uint8_t major; // ic_type in terms of uCOS
    uint8_t minor;
};
typedef struct chip_revision chip_revision_t;
/**
 * @brief Takes control to the ADFU routine from BROM.
 * @details useful when you want to load & run something
 * another after executing current application.
 * @warning on ATJ225x it doesn't return,
 * whereas ATJ227x wants to just return from the
 * application to enter ADFU.
 */
void BROM_enter_ADFU(void);

chip_revision_t BROM_get_chip_revision(void);

#endif // ATJ_BROM_H
