#!/bin/sh
# Build the ATJ2157 (ARM) payloads with plain arm-none-eabi-gcc.
# The repo Makefile appends -flto, which fails with this toolchain, so the
# link is done by hand. Run from firmware-re/.
set -e

CC=/usr/bin/arm-none-eabi-gcc
OC=/usr/bin/arm-none-eabi-objcopy
SRC=ref/actions_flash/payload_arm
OUT=build
CF="-Os -Wall -Wextra -std=c99 -fPIE -ffreestanding -march=armv7-m -mthumb -fno-strict-aliasing -fno-lto"

mkdir -p "$OUT"
for n in adfus nandread nandwrite nandhwsc hello sysreset poweroff; do
    o=$(mktemp -d)
    if [ "$n" = adfus ]; then start=0x118000; else start=0x11e000; fi
    "$CC" $CF -c "$SRC/start.s" -o "$o/start.o"
    "$CC" $CF -c "$SRC/$n.c"  -o "$o/$n.o"
    "$CC" -nostartfiles -nodefaultlibs -nostdlib \
        -Wl,-T,"$SRC/simple.ld" -Wl,-z,notext \
        -Wl,--defsym,IMAGE_START="$start" \
        "$o/start.o" "$o/$n.o" -o "$o/$n.elf"
    "$OC" -O binary -R .bss "$o/$n.elf" "$OUT/$n.bin"
    rm -rf "$o"
    printf "%-12s %8s bytes  IMAGE_START=%s\n" "$n" "$(wc -c < "$OUT/$n.bin")" "$start"
done
