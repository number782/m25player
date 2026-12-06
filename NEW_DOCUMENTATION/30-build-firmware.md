# 30 — Building firmware and tools

Everything here is run from `firmware-re/` unless stated otherwise.

## Host tools

```sh
cd firmware-re/src
make                 # builds ./adfu and ./probe (libusb-1.0 via pkg-config)
make clean
```

## ARM payloads

Requires `arm-none-eabi-gcc`.

```sh
cd firmware-re
sh src/build_payloads.sh    # adfus nandread nandwrite nandhwsc hello sysreset poweroff
```

The payload link is done by hand in the script because the repo Makefile's `-flto` breaks with
this toolchain. Flags: `-Os -Wall -Wextra -std=c99 -fPIE -ffreestanding -march=armv7-m -mthumb
-fno-strict-aliasing -fno-lto`. Sources are in `ref/actions_flash/payload_arm/`; only `adfus` is
linked at `0x118000`, every other payload at `0x11e000`.

| Payload | Size | Link address |
|---|---|---|
| `build/adfus.bin` | 1012 | `0x118000` |
| `build/nandread.bin` | 1912 | `0x11e000` |
| `build/nandhwsc.bin` | 525 | `0x11e000` |
| `build/hello.bin` | 38 | `0x11e000` |

`nandwrite.bin`, `poweroff.bin` and `sysreset.bin` are built by the same script.

## HELLO app

```sh
arm-none-eabi-gcc -Wall -Wextra -Os -nostdlib -e entry -T src/hello.ld \
    -mthumb -march=armv7 -o build/hello.elf src/hello.s
```

`src/hello.s` is written so it works whether the kernel returns after `svc` to the next
instruction or to the `bl` return address (`svc #N` followed by `bx lr`).

## Patched LFI images

Two builders, both operate on `work/lfi_repaired.bin` and recompute every checksum:

```sh
python3 src/build_hello_fw.py     # -> work/hello_fw.bin  (HELLO.AP + Tools menu)
python3 src/build_cfw.py          # -> work/cfw.bin       (current CFW)
```

`build_cfw.py` writes `work/cfw.bin`: 11,284,992 B, 128 entries. The current build is
version `CFW V0.4`, md5 `3cd73c051cada55afb44518fd8e4f04d`. The main menu list includes
Hello (app id 12) and omits Tools (app id 9), which otherwise opens the vendor Tools view as
an extra menu on this device. `fwhelper scan_lfi` reports no errors.

The patch works because the image is **full** (last data byte at 11,284,992), so space is
reclaimed inside an existing entry: `KERNEL.DRV` declares segments that end before its last
512-byte page, which is pure zero padding. `HELLO.AP` is placed in that hole, directly after the
shortened KERNEL, so every other file keeps its stock offset.

### What the CFW changes

| # | File | Change |
|---|---|---|
| 1 | `CONFIG.TXT`, `CONFIG.BIN` | active `MAINMENU_AP_ID_ARRAY` gains id `12` (Hello); id `9` (Tools) stays hidden |
| 2 | `MANAGER.AP` | unused slot 12 `user1.ap` → `hello.ap` |
| 3 | `HELLO.AP` (new) | 512-byte yqhx app, id 12, code base `0x110000`, data `0x200000` |
| 4 | `TOOLS.MCG` | root node gets a 7th Hello leaf, label index 187, handler `0x1804136d` |
| 5 | `TOOLS.STY` | label 187 → `"Hello\0"` |
| 6 | `TOOLS.AP` | 48-byte launcher stub at `0x1804136c`; overlay size `0x36c` → `0x39c` |
| 7 | `RECORD.AP` | `movw r0,#0x8014` at `0x1102f6` → `#0x8015` ("No" leaves the record screen) |
| 8 | `SETTING.AP` | build date → current CFW version (`CFW V0.4`) |

Only five 1 MiB blocks differ from stock: **0, 7, 8, 9, 10** (50 pages total). The builder
asserts every other entry is still at its stock offset.

### CONFIG editing rules

- `CONFIG.TXT` is **GB18030**-encoded (UTF-8 copy: `capture/CONFIG.TXT.utf8.txt`). The active
  line is followed by a Chinese comment; edit by **shifting** the remainder and reclaiming the
  difference from trailing zero padding, never by overwriting in place.
- `CONFIG.BIN` is a table of `(u32 offset, u32 length)` pairs starting at file offset `0x10`,
  followed by the values. Entry `0x18` is `MAINMENU_AP_ID_ARRAY`. Inserting bytes requires
  updating lengths and every later offset. The scripts are the authoritative implementation.

### Verify a built image

```sh
ref/actions_flash/fwhelper/fwhelper work/cfw.bin scan_lfi
python3 src/lfi_diff.py --only-changed --bytes work/lfi_repaired.bin work/cfw.bin
```

`lfi_diff.py` parses directory offsets correctly as **page numbers** (`offset = page * 512`)
and reports pure relocations as `0 bytes differ`.

## UPGRADE.HEX container

The container build (FWU v3, ECIES envelope, AFI payload) is documented in 50. It is a valid,
device-accepted container but not yet a working flash route.

## Ghidra on driver code

Use this to decompile a `.DRV` or `.AP` code segment. `DumpAll.java` dumps every function's
disassembly and decompiled C.

```sh
python3 src/elfwrap.py work/drv_lcd/DRV_LCD.elf --entry 0x119701 \
    seg 0x119700 work/drv_lcd/code.bin rx seg 0x202e80 work/drv_lcd/data.bin rw
mkdir -p work/ghidra
/opt/ghidra/support/analyzeHeadless work/ghidra drv_lcd -import work/drv_lcd/DRV_LCD.elf \
    -processor "ARM:LE:32:v7" -postScript DumpAll.java -scriptPath src/ghidra_scripts \
    -deleteProject > work/drv_lcd/ghidra_dump.txt
sed -e 's/^INFO  DumpAll.java> //' -e '/(GhidraScript)/d' work/drv_lcd/ghidra_dump.txt > work/drv_lcd/dump_clean.txt
```

Ghidra warns `Truncating block load for segment_1`; this is harmless. The `*.bin` segments
come from `DRV_LCD.DRV` file `0x800..0xecc` (code) and `0x1000..0x1050` (data). Ghidra
reports `FUN_00119d94` as a function because the SVC stub table at `0x119d94` looks like code;
see 60 for the table layout.
