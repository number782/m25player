# AGENTS.md

Reverse-engineering project for an Actions Semiconductor ATJ2157 (ARM, chip id 0x3051) MP3/voice-recorder firmware. Everything lives in `firmware-re/`. Work is: talk to the device over USB (ADFU protocol), capture RAM/NAND/boot ROM, unpack the LFI firmware image, disassemble the yqhx containers, and document findings. There is no git repo, no test suite, and no CI — verification means running a script against the artifacts in `capture/` and `work/`.

## Layout

- `src/` — the tools we write: `adfu.c`/`probe.c` (C, libusb), `disasm.py`, `archprobe.py`, `yqhx.py`, `elfwrap.py`, `lfi_diff.py`, `build_hello_fw.py`, `build_cfw.py` (Python 3, capstone 5).
- `NEW_DOCUMENTATION/` — the reconciled documentation set: `README.md` is the master index, then `00-project-overview.md` … `60-firmware-internals.md` and `90-pitfalls-and-blind-alleys.md`. Read these before starting any work; they are the project's memory. The original long-form notes are archived in `archive/original-notes-and-m25-documentation.zip` (provenance only; many old claims there are superseded).
- `capture/` — raw dumps from the device (read-only inputs).
- `work/` — generated artifacts: `work/fw_unpack/` (127 unpacked firmware files), `work/disasm/` (55 disassembly listings). Regenerate, don't hand-edit.
- `build/` — ARM payload binaries (`adfus.bin`, `nandread.bin`, ...).
- `ref/` — upstream reference code (`actions_flash`, `actions-hacking`). Treat as read-only reference; don't edit it.

## Build

Host tools (C, needs libusb-1.0 via pkg-config):

```sh
cd firmware-re/src && make        # builds ./adfu and ./probe
make clean
```

ARM payloads (needs `arm-none-eabi-gcc`; run from `firmware-re/`):

```sh
sh src/build_payloads.sh          # writes build/{adfus,nandread,nandhwsc,hello}.bin
```

## Running the tools

Device must be plugged in. `adfu` subcommands: `status|wait|inquiry|info|reset|read_mem <addr> <size> [path]|lfi <addr> <size> [path]|scsi <cdb_len> <hex-cdb> [data_len]`.

```sh
cd firmware-re/src && ./adfu status      # passive; ./adfu reset switches to ADFU mode
python3 src/archprobe.py work/fw_unpack          # which mode decodes a file/dir
python3 src/disasm.py probe work/fw_unpack
python3 src/disasm.py batch work/fw_unpack work/disasm
python3 src/disasm.py rom capture/rom_0_64K.bin 0 arm32 > work/disasm/BOOTROM.arm32.asm
python3 src/disasm.py single work/fw_unpack/UHOST.DRV code - arm32
python3 src/yqhx.py info work/fw_unpack/UHOST.DRV
python3 src/elfwrap.py out.elf --entry 0xbfc36c1c seg 0xbfc36000 work/uhost/code.bin rx seg 0x9fc24400 work/uhost/data.bin rw
ref/actions_flash/fwhelper/fwhelper work/lfi_repaired.bin scan_lfi
python3 src/lfi_diff.py --only-changed work/lfi_repaired.bin work/hello_fw.bin   # entry-by-entry image comparison
python3 src/build_hello_fw.py                                                   # rebuild work/hello_fw.bin from build/hello.elf
python3 src/build_cfw.py                                                        # rebuild work/cfw.bin (Tools + Hello + RECORD fix)
```

The full extract chain (reset → boot ROM → LFI → unpack) is documented in `NEW_DOCUMENTATION/40-read-firmware.md`.

## Conventions (observed)

- Documentation lives in `NEW_DOCUMENTATION/` as numbered topic files; new findings go there and in `90-pitfalls-and-blind-alleys.md` when they disprove an earlier claim. The old notes are archived, not maintained.
- Python tools are single-file stdlib scripts with subcommands and a docstring usage block; no packages, no deps beyond capstone.
- C tools are single-file, `-Wall -Wextra -O2`, libusb-1.0 only.
- Addresses are written as runtime addresses (e.g. `0xbfc36000`), with bit 0 of entry points being the Thumb bit — odd export values are normal, not a typo.

## Pitfalls

- USB PID encodes mode: `10d6:10d6`/`20d6:20d6` = ADFU, `...:1101`/`...:2101` = mass storage (ADFU PID + 0x2b). In mass-storage mode ADFU commands fail with EIO until the kernel driver is detached; `./adfu reset` is the mode switch. The device reboots back to mass-storage when an ADFU session ends, so switch + handler-load + payload must happen in ONE `actions_dump` invocation.
- SCSI INQUIRY (`0x12`) returns `status=2` on this firmware — it lives in UHOST.DRV, not the Boot ROM. Don't treat that as a bug to fix.
- `READRAM` is address-masked: `0x0`, `0x80000`, `0x100000` all alias the same 256 KiB SRAM window. Boot ROM/NAND need the `adfus` stub payloads, not stock commands.
- capstone 5 API only: `Cs(arch, mode)`, `md.detail = True`, `.mnemonic`/`.op_str`. The capstone-4 style (`Cs_armv7()`, `opname`) is broken here. Mode "arm32" (`CS_MODE_ARM|CS_MODE_THUMB`) is the correct one for everything on this chip; MIPS modes decode nothing real.
- Ghidra: use `ARM:LE:32:v5t` for the Boot ROM (`v5` has no Thumb and produced garbage), `v7`/`v8` for `.AP`/`.DRV` payloads. Boot ROM code starts at `0x1C0`; the first `0x100` bytes are a data table.
- In the yqhx header, `extra` is only `(file_off, size)` — no runtime base. `init`/`exit` fields are opaque for some drivers (e.g. UHOST.DRV).
- `CONFIG.TXT` is GB18030-encoded; the UTF-8 copy is `capture/CONFIG.TXT.utf8.txt`.
- The repo Makefile's `-flto` breaks with arm-none-eabi; payload builds link by hand in `build_payloads.sh`.
