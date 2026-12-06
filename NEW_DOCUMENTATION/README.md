# ATJ2157 firmware RE — master index

> **One line:** everything verified about the Actions ATJ2157 voice recorder ("m25") and how to
> talk to it, build, read and write its firmware, organized so you read this page once and then
> open exactly one sub-document.

## The components

| # | Document | One-sentence summary | Open it when you need to… |
|---|---|---|---|
| 00 | [00-project-overview.md](00-project-overview.md) | What the project is, where every artifact lives, and the current verified state. | orient yourself, find a file, or check whether a capability already works. |
| 10 | [10-device.md](10-device.md) | Hardware facts: the ATJ2157 chip, USB identities, memory map, NAND geometry, boot records and recovery. | know what the device is or where something is mapped. |
| 20 | [20-adfu-protocol.md](20-adfu-protocol.md) | How the host talks to the device: USBC/USBS framing, ADFU CDBs, mode switching and the payload-loading chain. | send a command, switch modes, or load/execute a payload. |
| 30 | [30-build-firmware.md](30-build-firmware.md) | How to build the host tools, ARM payloads, the HELLO app, and patched LFI/CFW images. | compile anything or produce a new firmware image. |
| 40 | [40-read-firmware.md](40-read-firmware.md) | How to dump Boot ROM/boot records/LFI, repair and unpack the image, and disassemble its modules. | extract or analyze firmware. |
| 50 | [50-write-firmware.md](50-write-firmware.md) | How to write the image back to NAND through the vendor flash driver, plus the state of the UPGRADE.HEX route. | flash, restore, or verify the device. |
| 60 | [60-firmware-internals.md](60-firmware-internals.md) | What is inside the image: LFI and yqhx formats, CONFIG/menu/app wiring, driver layout and SVC stubs. | modify behavior or understand a module. |
| 90 | [90-pitfalls-and-blind-alleys.md](90-pitfalls-and-blind-alleys.md) | Every trap, disproved theory and superseded claim, so none is repeated. | before trusting an old note or trying a "new" idea. |

**Recommended reading order:** 00 → 10 → 20 → 40 (read) → 60 (internals) → 30 (build) → 50 (write),
with 90 consulted whenever an old document disagrees with itself.

## Canonical facts

| Fact | Value |
|---|---|
| SoC | Actions ATJ2157, ARM 32-bit (mixed ARM/Thumb), ADFU chip id `0x3051` |
| NAND | Micron id `2c 68 04 4a a9`, 4 KiB pages, 256 pages/block, 1 MiB erase blocks, ~4 GB |
| Firmware image | 11,284,992 B (`0xac3200`), 127 entries; md5 `39f96280db187182a8c989dc0b8461fe` (`work/lfi_repaired.bin`) |
| Current CFW | `work/cfw.bin`, 128 entries, md5 `3cd73c051cada55afb44518fd8e4f04d` (CFW V0.4; not yet flashed) |
| NAND-write driver | `work/fwsc644_patched.bin` (stock `fwscf644.bin` + header fields patched from our own BREC) |
| Chip record | `work/nandinfo.bin` = `capture/brec0.bin[0x80:0x100]` |

## Where everything lives

```
/home/andrew/Projects/mp3/
├── AGENTS.md                    project rules and layout
├── m25-PORT-DOCUMENTATION.md    older consolidated write-up (partly superseded; see 90)
├── NEW_DOCUMENTATION/           this reconciled documentation set
└── firmware-re/
    ├── src/      host tools, payloads, firmware builders
    ├── notes/    the original numbered working log (source material for this set)
    ├── capture/  raw dumps from the device (read-only inputs)
    ├── work/     generated artifacts (repaired image, CFW, disassembly, driver images)
    ├── build/    ARM payload binaries (adfus, nandread, nandhwsc, nandwrite, hello, …)
    └── ref/      upstream reference code and docs (read-only)
```

## Old notes → this set

| This document | Replaces / consolidates |
|---|---|
| 00-project-overview | `AGENTS.md`, `MASTER_NEXT_STEPS.md`, the m25 doc's summary sections |
| 10-device | `00-device.md`, parts of `20-ram-map.md`, `30-firmware.md`, `81-…` device state |
| 20-adfu-protocol | `10-adfu-protocol.md`, `20-ram-map.md`, ADFU parts of the m25 doc |
| 30-build-firmware | build sections of `AGENTS.md`, `70-hello-menu.md`, `90-cfw-tools-hello-record.md` |
| 40-read-firmware | `30-firmware.md`, `50-disassembly.md`, `60-ghidra-arm-mode.md`, `40-uhost.md` |
| 50-write-firmware | `80-nand-write-solved.md`, `81-device-state-and-recovery.md`, write parts of the m25 doc |
| 60-firmware-internals | `40-uhost.md`, `70-hello-menu.md`, `90-cfw-tools-hello-record.md`, LFI parts of the m25 doc |
| 90-pitfalls-and-blind-alleys | every "DISPROVED"/"CORRECTION" section scattered through the notes |

The originals in `firmware-re/notes/` are the long-form evidence trail; this set is the
distilled, reconciled version. When they disagree, the later numbered note wins and 90 records
the correction.

## Ground rules earned on this project

1. **Poison every destination buffer before trusting a read.** A failed read leaves the buffer
   untouched and can look like success.
2. **Calibrate every status byte against a known-good operation** before building a theory on it.
3. **Run the whole ADFU chain in one invocation.** The device leaves ADFU as soon as the session
   ends.
4. **Only write region `0xC0`** (firmware image) through the flash driver; `0x40`/`0x46` are the
   boot records.
5. A write of data that is already there proves nothing. Verify with a read-back that *must*
   change.
