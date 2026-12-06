# 00 — Project overview

## What this is

A reverse-engineering project for an **Actions ATJ2157** voice recorder ("m25", USB voice
recorder with a ~4 GB parallel NAND, a `VOICE` FAT volume and an SD-card slot). The work spans:
talking to the device over USB (ADFU), dumping RAM/NAND/Boot ROM, unpacking the LFI firmware
image, disassembling the yqhx containers, patching the image, and writing it back.

There is no git repo, no test suite and no CI. **Verification means running a script against the
artifacts in `capture/` and `work/`, or against the device.**

## Project layout

| Path | Contents |
|---|---|
| `firmware-re/src/` | The tools we wrote: `adfu.c`/`probe.c` (C, libusb), `disasm.py`, `archprobe.py`, `yqhx.py`, `elfwrap.py`, `lfi_diff.py`, `build_hello_fw.py`, `build_cfw.py`, `build_payloads.sh`, `nandwrite.c`, shell wrappers (`nand_do.sh`, `fwsc_*.sh`, `install_upgrade.sh`) |
| `firmware-re/notes/` | The numbered working log (`00-device.md` … `90-cfw-tools-hello-record.md`) and `MASTER_NEXT_STEPS.md` |
| `firmware-re/capture/` | Raw dumps from the device: Boot ROM, MBREC/BREC, LFI, RAM, HAL window, config, USB descriptors |
| `firmware-re/work/` | Generated artifacts: `lfi_repaired.bin`, `cfw.bin`, `fw_unpack/` (127 files), `disasm/`, `fwup/` (Ghidra ELFs), driver images |
| `firmware-re/build/` | ARM payload binaries: `adfus.bin`, `nandread.bin`, `nandhwsc.bin`, `nandwrite.bin`, `hello.bin`, `poweroff.bin`, `sysreset.bin` |
| `firmware-re/ref/` | Upstream reference code: `actions_flash` (ADFU/LFI tooling), `actions_fwsc` (vendor flash drivers + a02-os docs). Read-only. |

## Verified state (snapshot)

| Capability | State |
|---|---|
| Identify device / switch to ADFU | **works** (`src/adfu`) |
| Dump Boot ROM, MBREC/BREC, LFI | **works** (`actions_dump` + `adfus`/`nandread` payloads) |
| Repair/verify/unpack LFI | **works** (`fwhelper`), 127 files recovered |
| Disassemble all modules | **works** (capstone; 55 listings in `work/disasm/`) |
| Patch image with valid checksums | **works** (`build_hello_fw.py`, `build_cfw.py`) |
| Read NAND through vendor flash driver | **works** (`fwsc_read.sh`) |
| Write NAND through vendor flash driver | **works** with the header-patched driver (`fwsc_fix_block.sh`); used to repair the unit |
| `UPGRADE.HEX` on-device updater | container **accepted**, write **fails at ~10 %** with nothing committed |
| CFW flashed and run | **not yet** — `work/cfw.bin` is built and statically verified only |
| SVC number → handler mapping | **unresolved** (runtime-only table) |

## Key artifacts

| File | What it is |
|---|---|
| `work/lfi_repaired.bin` | The canonical firmware image, 11,284,992 B, md5 `39f96280db187182a8c989dc0b8461fe` |
| `work/cfw.bin` | Current CFW V0.4: Hello (app 12) in the main menu, Tools (app 9) hidden, RECORD "No" exits; md5 `3cd73c051cada55afb44518fd8e4f04d` |
| `work/fw_unpack/` | The 127 modules extracted from the image |
| `work/fwsc644_patched.bin` | Vendor NAND driver with the header fields that writes need |
| `work/nandinfo.bin` | 128-byte NAND chip record taken from `capture/brec0.bin[0x80:0x100]` |
| `capture/rom_0_64K.bin` | Boot ROM |
| `capture/mbrec0.bin`, `capture/brec0.bin` | Master boot record and boot record |
| `capture/lfi_raw.bin` | Raw NAND LFI dump (22 MiB, two copies) |

## The device in one paragraph

The ATJ2157 is an ARM SoC (chip id `0x3051`) with a mask Boot ROM that always implements ADFU
recovery, a parallel NAND (~4 GB, 4 KiB pages, 1 MiB blocks), SRAM around `0x100000`, and two
address views of its internal memories (`0xbfc…`/`0x9fc…` IRAM/DRAM aliases and `0x11…`/`0x20…`
SRAM/DRAM). At boot the ROM loads `MBREC`, then `BREC`, which validates the LFI image, can
restore it from a mirror copy, and falls back to ADFU if it cannot boot. The firmware itself is
an LFI container of 127 yqhx modules: kernel, drivers, audio codecs, apps, UI styles and config.

## Documentation set

Read `README.md` first, then the sub-document matching your task. `90-pitfalls-and-blind-alleys.md`
is the memory of everything that was tried and failed; consult it before re-testing an idea.
