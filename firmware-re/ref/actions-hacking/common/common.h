#ifndef ATJ_COMMON_H
#define ATJ_COMMON_H

#include <stdint.h>

/* Supported chips */
#define ATJ2259C (22593)
#define ATJ2273C (22733)
#define ATJ2273S (22735)

#define SOC_FAMILY_ATJ225x (225)
#define SOC_FAMILY_ATJ227x (227)
#define SOC_FAMILY(soc_version) ((soc_version) / 100)

#if SOC_FAMILY(SOC_VERSION) == SOC_FAMILY_ATJ225x
#include "atj2259regdef.h"
#elif SOC_FAMILY(SOC_VERSION) == SOC_FAMILY_ATJ227x
#include "atj2273regdef.h"
#else
#error "Unsuppoted SoC version"
#endif

#endif // ATJ_COMMON_H
