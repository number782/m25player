# 40 — Reading firmware

## 1. Enter ADFU

```sh
cd firmware-re/src && ./adfu reset     # mass storage -> ADFU, waits and retries
./adfu info                           # expect \0CADFUD + 0x3051
```

## 2. Dump Boot ROM, boot records and LFI

All in one `actions_dump` invocation per dump:

```sh
cd firmware-re/ref/actions_flash

# Boot ROM (64 KiB)
./actions_dump chip 2157 simple_switch 0x118000 ../../build/adfus.bin \
    read_mem2 0 64K ../../capture/rom_0_64K.bin

# Master boot record + boot record
./actions_dump chip 2157 simple_switch 0x118000 ../../build/adfus.bin \
    read_brec ../../build/nandread.bin ../../capture/mbrec0.bin 0 ../../capture/brec0.bin

# LFI, primary + mirror (22 MiB, ~13 s)
./actions_dump chip 2157 simple_switch 0x118000 ../../build/adfus.bin \
    find_lfi ../../build/nandread.bin 0 ../../capture/lfi_raw.bin
```

`read_brec` prints `firmware size = 0xac3200`. `find_lfi` builds the logical→physical block map
from each block's `ff 40 <n>` user-data tag and dumps both copies.

## 3. Repair, verify, unpack

```sh
cd firmware-re/work
../ref/actions_flash/fwhelper/fwhelper ../capture/lfi_raw.bin \
    lfi_repair 0x5619 0x100 0x1000 lfi_repaired.bin     # 11,284,992 B
../ref/actions_flash/fwhelper/fwhelper lfi_repaired.bin scan_lfi
mkdir -p fw_unpack && cd fw_unpack
../../ref/actions_flash/fwhelper/fwhelper ../lfi_repaired.bin unpack_lfi
```

`0x5619` = `0xac3200 >> 9` (512-byte sectors). `lfi_repair` cross-references the two NAND copies
and repairs damaged pages by solving a per-page checksum subset-sum.

Expected result: **127 files, 11 MiB** — 22 `.TBL`, 20 `.AP`, 19 `.STY`, 17 `.DRV`, 17 `.AL`,
12 `.MCG`, 7 `.BIN`, 4 `.$$$`, plus `CONFIG.BIN/.SPC/.TXT`, `LEGAL.TXT`, `M_TYPE.TXT`,
`UNICODE.FON`, `.EFX`, `.CFG`, `.INI`, `.MP3`. Notable: `KERNEL.DRV`, `NAND.DRV`, `CARD.DRV`,
`UHOST.DRV`, FAT drivers, codecs `ADMP3/ADAAC/ADFLAC/ADOGG/ADWMA/ADWAV.AL`, apps `MAINMENU.AP`,
`MUSIC.AP`, `RECORD.AP`, `BT.AP`, `BTENGINE.AP`, `EBOOK.AP`, `FWUPDATE.AP`, `TOOLS.AP`.

Canonical md5 of the repaired image: `39f96280db187182a8c989dc0b8461fe`.

## 4. Read NAND through the vendor flash driver (alternate)

When you need a driver-level read rather than `find_lfi`:

```sh
cd firmware-re
sh src/fwsc_read.sh <byte-offset> <byte-size> <outfile> [driver]
```

It performs the three preparation steps that must not be skipped: `nandhwsc.bin` scan →
128-byte chip record at `0x125400` → `fwscf644.bin` at `0x11e000`, entry `+0x200`, status
`NAFWSC`. Then `read_lfi`.

NAND payload reads (page-level, for debugging) use `src/nandwrite.c`:

```sh
sh src/nand_do.sh <mode> <page> <pattern> [bsel]
```

**Reading rule:** poison the destination buffer first. A failed read leaves the buffer
untouched. NAND DMA only lands in `0x11a000..0x11bfff`; a buffer outside that window receives
nothing.

## 5. Disassemble

Everything on this chip is ARM. `arm32` = `CS_MODE_ARM | CS_MODE_THUMB` handles the mixed
ARM/Thumb code.

```sh
cd firmware-re
python3 src/archprobe.py work/fw_unpack               # mode probe per file
python3 src/disasm.py probe work/fw_unpack             # per-file mode + branch ok/bad
python3 src/disasm.py batch work/fw_unpack work/disasm
python3 src/disasm.py rom capture/rom_0_64K.bin 0 arm32 > work/disasm/BOOTROM.arm32.asm
python3 src/disasm.py single work/fw_unpack/UHOST.DRV code - arm32
```

Result: 55 listings, ~147,795 instruction lines. Non-code entries (`.STY`, `.TBL`, `.MCG`,
`.BIN`, `.FON`, `.$$$`, `.MP3`) produce no plausible branch in any mode and are data.

## 6. Ghidra

| Target | Language |
|---|---|
| Boot ROM (mixed Thumb-1/Thumb-2, ARMv5TE-era) | `ARM:LE:32:v5t` |
| `.AP` / `.DRV` / `.AL` payloads (Thumb-2) | `ARM:LE:32:v7` or `v8` |

Ghidra has no separate "ARM16" language: Thumb is the same 32-bit ARM language with the
internal context register `TMode = 1`. Force Thumb with `F12` or right-click → Disassemble →
Thumb; inspect with `Ctrl+R`.

For the Boot ROM: import at offset 0, create a function at `0x1C0` with `TMode=1`; the first
`0x100` bytes are a data table and the vectors at 0 are not a real exception table.

For payloads, wrap segments as ELF at their runtime base so addresses are real:

```sh
python3 src/elfwrap.py out.elf --entry 0xbfc36c1c \
    seg 0xbfc36000 work/uhost/code.bin rx \
    seg 0x9fc24400 work/uhost/data.bin rw
```

## 7. yqhx / LFI helpers

```sh
python3 src/yqhx.py info work/fw_unpack/UHOST.DRV
python3 src/lfi_diff.py --only-changed work/lfi_repaired.bin work/hello_fw.bin
```

`yqhx.py` parses module headers; `lfi_diff.py` compares two images entry by entry.
