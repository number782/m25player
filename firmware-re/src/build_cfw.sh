#!/bin/sh
# Build the HELLO test app and package it into a verified CFW image.
# Defaults assume the captured/repaired source image lives in ../work.
set -eu

here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
src=${1:-"$here/../work/lfi_repaired.bin"}
out=${2:-"$here/build/cfw.bin"}
app="$here/build/hello.elf"

mkdir -p "$here/build"
arm-none-eabi-gcc -nostdlib -nostartfiles -nodefaultlibs \
    -march=armv7-m -mthumb -T "$here/hello.ld" \
    "$here/hello.s" -o "$app"
python3 "$here/build_cfw.py" --src "$src" --out "$out" \
    --app "$app" --version 'CFW V1.7'

printf 'built CFW image: %s\n' "$out"
