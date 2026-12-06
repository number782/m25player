#include <stddef.h>

#include "pmu.h"
#include "cmu.h"
#include "uart.h"
#include "brom.h"
#include "timer.h"

int main(void)
{
    PMU_init(&pmu_default_config);
    CMU_init(&cmu_default_config);
    CMU_gate_unneeded();
    UART1_setup(115200);

    UART1_puts("PMU,CMU,UART OK, if you see that\r\n");

    UART1_puts("BROM contents:\r\n");
    for (int i = 0; i < 65536; i++) {
        UART1_put_hex8(REG8(0xbfc00000 + i));
        if ((i & 0x3f) == 0x3f)
            UART1_puts("\r\n");
    }
    UART1_puts("Going back to ADFU\r\n");
    /* let's take some time finishing UART transfer */
    delay(20000);

    BROM_enter_ADFU();
    return 0;
}
