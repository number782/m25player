NB: At the moment produced binaries use part of IRAM to avoid breakage
    of the BROM ADFU during and after executing these binaries.

Command examples:
===============================================================

rebuild `input` binary for ATJ2259C:
make -C ./input SOC_VERSION=ATJ2259C clean
make -C ./input SOC_VERSION=ATJ2259C

upload `skeleton` binary to ATJ2259C and execute it:
make -C ./input SOC_VERSION=ATJ2259C run

===============================================================

Supported devices:
ATJ2273C - X12 console, PCB number:
ATJ2273S - X20 mini console
ATJ2259C - Ritmix RZX-46 console

===============================================================

Most of the applications use UART for report activities,
so please find it on your board and connect to PC via USB-to-TTL converter.
