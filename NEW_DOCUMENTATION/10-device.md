# 10 — Device knowledge

## Identity

| Item | Value |
|---|---|
| SoC | Actions **ATJ2157**, ARM 32-bit, mixed ARM/Thumb code |
| Chip id (ADFU info) | `0x3051` (ATJ2127, a MIPS part, answers differently) |
| USB descriptor | USB 2.0 High Speed, vendor-specific interface (class 255), bulk EP `0x81` IN / `0x02` OUT, 512-byte packets, no string descriptors |
| Firmware size (BREC) | `0xac3200` = 11,284,992 B |

## USB identities and modes

Actions owns two vendor IDs; the product ID encodes the mode:

| USB ID | Mode |
|---|---|
| `10d6:10d6`, `20d6:20d6` | **ADFU recovery** — bulk-only vendor protocol, no filesystem |
| `10d6:1101`, `20d6:2101` | **USB mass storage** — normal FAT volume(s) |

Mass-storage PID = ADFU PID + `0x2b`. On this unit mass storage enumerates as
`20d6:2101` ("ACTIONS HS USB FlashDisk").

## Storage volumes

| Volume | Size | Label | Contents |
|---|---|---|---|
| internal | 3.9 GB | `VOICE` | `MUSIC.LIB`, `M3U.LIB`, `EBOOK.LIB`, `RECORD/` |
| SD card | 29.3 GB (when present) | serial `EC95-4FBB` | media files, same `.LIB` files |

The device's updater browses **internal** storage, so `UPGRADE.HEX` must be on `VOICE`, not the
card. The Tools menu appears when the card is **absent**; with a card inserted the player menu is
shown instead.

Mount as a normal user:

```sh
udisksctl mount -b /dev/sda1      # -> /run/media/$USER/VOICE
udisksctl unmount -b /dev/sda1
```

## Memory map

| Address | What |
|---|---|
| `0x100000+` | SRAM; the `READRAM` window is 256 KiB and **address-masked** (see 20) |
| `0x118000` | `adfus` handler slot |
| `0x11a000..0x11bfff` | SRAM window the NAND DMA reliably writes to |
| `0x11e000` | second-stage payload slot (nandread / nandhwsc / nandwrite / fwsc driver base) |
| `0x11ffe0` | control block for `nandwrite.bin` |
| `0x120000`, `0x124008`, `0x125400` | payload args / result block / flash-driver chip-record slot |
| `0x100920` | NAND args block used by `nandread` |
| `0x200000+` | DRAM |
| `0xbfc00000` | IRAM view (e.g. `UHOST.DRV` code `0xbfc36000`) |
| `0x9fc00000` | DRAM view (e.g. `UHOST.DRV` data `0x9fc24400`) |
| `0xc0000000` | system control / resets |
| `0xc0001000` | clocks (CMU) |
| `0xc0030000` | PMU/RTC; watchdog kick at `0xc003001c` |
| `0xc0070400` | system DMA controller (used for NAND program) |
| `0xc0150000` | NAND controller base |
| `0xc01c0000` | pad/pin-mux block: pin config `0xc01c0004 + 4*pin`, GPIO out-en `0xc01c0200`, set `0xc01c0210`, clear `0xc01c0220` |

Two address maps coexist in one firmware image: `0x11xxxx`/`0x20xxxx` (SRAM/DRAM) and
`0xbfcxxxxx`/`0x9fcxxxxx` (classic Actions IRAM/DRAM). Both are real; which one a module uses is
decided by its yqhx header.

## NAND

| Field | Value |
|---|---|
| NAND id | `2c 68 04 4a a9` (Micron `0x2c`, device `0x68`) |
| Page size | 4096 B (`psize = 0x1000`) |
| Sectors per page | 8 (`psec`) |
| Pages per block | 256 (`h8 = 0x100`) |
| Erase block | **1 MiB** |
| Read granularity | 4 × 256 B = 1 KiB (`rsize`) |
| Timing/config | `b1=3`, `b2=0x2a`, `b4=0x18`, `b5=0`, `cmd_fe=0`, `readmsk=0xf` |
| Capacity | ~4 GB → ~4096 blocks |

Facts that matter operationally:

- Each LFI block carries an 8-byte user-data tag `ff 40 <logical block> 00 00 00 00`.
  `find_lfi` resolves the logical→physical block map from these tags, so **the physical
  placement is not fixed** and must never be hardcoded.
- The LFI logical image is contiguous: **logical file offset == NAND byte offset**.
- A rewrite allocates a **fresh physical block** and retires the old one, so retries are safe.
- The Boot ROM contains only a NAND **read** driver (reset + read + ECC fetch). Program/erase
  lives in the vendor flash driver (see 50).

## Boot chain and recovery

1. **Boot ROM** (64 KiB mask ROM at 0): always implements ADFU (`USBC`/`USBS`, `CADFUD` info,
   `0xcc`/`0xcb`/`0xcd`). It cannot be overwritten by a firmware update.
2. **MBREC** (master boot record), then **BREC** (boot record). BREC validates the LFI image,
   keeps primary and mirror copies, can restore one from the other, installs the kernel, and
   falls back to ADFU when it cannot boot. Its strings include `check lfi start...`,
   `restore src_lfi...`, `restore mir_lfi...`, `install kernel...`, `welcome adfu!`.
3. **Kernel** (`KER_TEXT`, `KER_DATA`, `KER_INIT`) starts the firmware.

Because ADFU is mask ROM and the firmware image region is separate from MBREC/BREC, a bad
firmware image is recoverable through ADFU. This was proven in practice: the image was partly
erased, then restored through the vendor driver and the unit booted again.

The ROM also has a card-boot path (candidate offsets `0, 0x80, 0x100, 0x200`; `MBREC` byte 2 is
`0x5A`, which qualifies), but it was not needed and has not been exercised on this unit.

## What the device is not

- It is not ATJ2127/MIPS. MIPS decoders produce zero plausible in-segment branches on every
  component.
- It is not an SPI-NOR player. The NAND is parallel at `0xc0150000`. The `ref/` docs that talk
  about SPI NOR and a scrambler describe a different board.
