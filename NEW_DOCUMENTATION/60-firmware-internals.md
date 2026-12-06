# 60 — Firmware internals

Everything here is inside `work/lfi_repaired.bin` unless stated otherwise.

## LFI container

| Offset | Meaning |
|---|---|
| `0x00` | Magic `0x0ff0aa55` |
| `0x04` | Version string (`"1.10" "1.56"` on this unit) |
| `0x10` | Directory checksum: `checksum32(bytes[0x200..0x2000])` |
| `0x1fe` | Head checksum: `checksum16(bytes[0..0x1fe])` |
| `0x200` | Directory: 240 slots × `0x20` bytes |

Directory record (FAT-style 11-byte space-padded name):

```
+0x00 char[11]  NAME    EXT
+0x10 u32        first page number   (byte offset = page * 512)
+0x14 u32        length in bytes
+0x18 u32        flags
+0x1c u32        checksum32 of the file
```

`checksum16` = sum of little-endian `u16`; `checksum32` = sum of little-endian `u32`.

The image is 11,284,992 B (`0xac3200`) with 127 entries. The **offset field is a page number**,
not a byte offset.

## yqhx module container

Every executable module (`.AP`, `.DRV`, `.AL`) starts with a yqhx header. Example (`UHOST.DRV`):

```
hdr 00040244 | 'yqhx' | code 0x800+0xff8 @0xbfc36000 | data 0x1800+0x294 @0x9fc24400
     bss 0x4c @0x9fc1bc00 | init 0x12024c00 | exit 0x120a4c00
     extra 0x2000+0x3400 | export 0xbfc36c1c
```

| Field | Meaning |
|---|---|
| `code`, `data` | `(file_offset, size, runtime_base)` triples |
| `bss` | `(size, runtime_base)` |
| `extra` | **only `(file_offset, size)`** — no runtime base |
| `init`, `exit`, `export` | runtime addresses; `init = code_base \| 1` for APs; odd addresses carry the Thumb bit |

The header points at the entry stub; `code_size` does not bound the module. Real code and
literal pools often continue past the declared code segment (`FWUPDATE.AP`: declared
`0x2800..0x2e1c`, real code to `0x5800`+).

## Modules and address maps

Unpacked image: 127 files, 11 MiB. Categories: 22 `.TBL`, 20 `.AP`, 19 `.STY`, 17 `.DRV`,
17 `.AL`, 12 `.MCG`, 7 `.BIN`, 4 `.$$$`, plus config/font/text files.

Two address maps coexist in one image:

| Module | Code base | Data base | Export |
|---|---|---|---|
| `KERNEL.DRV` | `0x119f80` | `0x201e00` | `0x108001` |
| `UHOST.DRV` | `0xbfc36000` | `0x9fc24400` | `0xbfc36c1c` |

`0x11xxxx`/`0x20xxxx` is the ATJ2157 SRAM/DRAM map; `0xbfc…`/`0x9fc…` is the classic Actions
IRAM/DRAM view. Both are valid in this one LFI.

Roles: `UDISK.AP` is the **device** USB personality (mass storage + vendor SCSI);
`UHOST.DRV` is the USB **host** driver. `NAND.DRV` is a 52-byte shim into the resident HAL at
`0x115xxx`. `KERNEL.DRV` carries the kernel code plus an `extra` region based at `0x108000`.

Drivers are **not resident at rest**: byte-comparing LFI segments against live SRAM gives ~0.5 %
match for UHOST code and ~2.2 % for KERNEL. They are decrypted/decompressed into RAM on mount,
and `write_mem` relocates/transforms images, so a post-write dump does not byte-match the file.

## CONFIG

- `CONFIG.TXT` is GB18030 text (UTF-8 copy: `capture/CONFIG.TXT.utf8.txt`).
- `CONFIG.BIN` (2560 B) is a table of `(u32 offset, u32 length)` pairs starting at file offset
  `0x10`, followed by the values. Entry `0x18` is `MAINMENU_AP_ID_ARRAY`.
- App id comments in `CONFIG.TXT`:

  ```
  music-0 audible-1 video-2 pic-3 ebook-4 folder-5
  voice-6 record-7 radio-8 tool-9 setting-10 bt-11
  ```

- `MANAGER.AP` carries the id → module registry: 27 NUL-terminated names at file offset
  `0x482a`, in id order. Ids 12/13/14 are reserved (`user1.ap`/`user2.ap`/`user3.ap`); id 12 is
  used for `HELLO.AP`.

## Menus

- `MAINMENU.STY` holds menu text as UTF-16LE in per-language tables of `(u32 offset, u32 length)`
  records starting at `0x67f10`, `0x681b0`, `0x6849e`, …
- `MAINMENU.MCG` holds the menu tree with GB18030 node names.
- `TOOLS.MCG` format (verified): 16-byte header (`"test"` at 0, `u16 node_header_off = 0x10`,
  `u16 node_count` at `0x0c`), then 12-byte node headers:

  ```
  u16 id; u16 child_count; u32 child_off; u32 parent
  ```

  and 20-byte child records:

  ```
  u16 target    (0x7fff = leaf, else submenu node id)
  u16 label     (STY label index)
  u32 unused
  u32 handler   (Thumb address, called with the menu context in r0)
  u32 unused; u32 unused
  ```

  Top-level nodes are `0xba` ("Tools", label 186) and `0xbb`. `0xba`'s six children are the
  no-card Tools menu (Calendar / Stopwatch / Alarm / Timer / Firmware upgrade / Auto upgrade).

How an app id maps to a menu label is **not established** (see 90).

## AP entry convention and SVCs

AP entry prologues are identical across modules: save the caller argument, call `svc 0x10` to
get this app's index, bail on -1, register the scene table (`svc 0x0f`), then run the body
(`svc 0x10`).

The syscall stubs are a **packed table of single `svc #N` instructions**, each entered with
`bl` at its own address. Every module carries the same 21-entry table. `MAINMENU.AP` instead
uses `movw ip,#lo; movt ip,#hi; bx ip` thunks jumping into `0x18xxxxxx`.

The kernel's SVC dispatcher and the SVC-number → handler mapping are **unresolved**: the
handler table is filled at runtime and no static jump table exists in the captured images.

## Firmware update code

`FWUPDATE.AP` is the updater app (`FUN_00112400` driver, `FUN_00112670` writer,
`FUN_0011258c` validator). It mounts `nand.drv`/`card.drv`/`uhost.drv`, resolves the AFI entries,
writes in 16 KiB chunks through kernel storage calls, then validates. `TOOLS.STY` and
`UPGRADE.STY` provide its UI. See 50 for the container and the measured failure.

## DRV_LCD.DRV (Ghidra, partial)

Analysed from `work/drv_lcd/` (code runtime `0x119700`, 1740 bytes; data runtime `0x202e80`,
80 bytes). Header: `init=0x13800001`, `exit=0x13800041`, export table at data `0x202e98`.
Status: the blitter and framebuffer path are read; the register block identity is a
**hypothesis**.

**Export table** (data `0x202e98`, 14 words). Code pointers, Thumb bit set:

| Export ptr | Function | Role (from body) |
|---|---|---|
| `0x119be5` | `FUN_00119be4(char*)` | takes a string (text draw, not yet read) |
| `0x119cc1` | `FUN_00119cc0(byte, ...)` | 4-argument call, body not yet read |
| `0x1197d5` | `FUN_001197d4(buf, npix)` | **blit `npix` RGB565 pixels** (main draw call) |
| `0x119815` | `FUN_00119814(ushort*, n)` | reads `n` pixels back, RGB565 from packed word |
| `0x119967` | `FUN_00119966(on)` | panel state: stores byte to `DAT_001199c8`, sets/clears bit `0x400` |
| `0x119b2d` | `FUN_00119b2c(x, y)` | window origin: `x*2` / `y*4` offsets |
| `0x119a37` | `FUN_00119a36(sel)` | framebuffer select (0 or 1), waits for completion flags |
| `0x1199e5` | `FUN_001199e4(addr, ...)` | framebuffer address map (see below) |

Interleaved tags `0x1382xxxx` follow the export pointers. They are opaque, like the header
`init`/`exit` fields. Read them as record tags, not addresses.

**Register block (hypothesis `0xc01a0000`)**: `DAT_00119890` points at `0xc01a0000`. Offsets used:
- `+0x00` control: set `(ctrl & mask) | 1`, masks `0xe7ffff3f`, `0xe7efff3f`, `0xe7cfff37`,
  bit `0x40` = pixel path, bit `0x100040` = raw byte path.
- `+0x10` command/address: written `0` before each raw byte.
- `+0x14` data/FIFO: pixel words written here. Each `RGB565` pair is converted to
  `(b0&0xf8)<<16 | ((b0&7)<<3 | b1>>5)<<10 | (b1&0x1f)<<3`.
- Clock divider: `FUN_00119d42(param)` writes `0xc0001034` (clock block, see the peripheral map)
  as `(old & 0xfffffcf0) | 0x200 | (div-1)`, `div` the smallest `1..12` with `param/div <= 0x1e`.

**Framebuffer and geometry**
- `0x9600` is written as the frame size in `FUN_00119966` and `FUN_00119a36`. That is
  `0x9600 = 38400 = 240 x 160`, which is the most likely panel size (not yet cross-checked
  against the LCD datasheet or CONFIG).
- `FUN_001199e4(addr)` maps the RAM address into the controller's bus view:
  `0x200000..0x207fff` → `addr + 0x0fe00000`, `0x300000..0x307fff` → `addr + 0x17d00000`
  (inside the `0x17xx` window), and `0x100000+` → `addr & 0x1ffff + 0x100000`.
  The `0x200000` SRAM window therefore appears at bus address `0x10000000`.

**SVC table.** `FUN_00119d94` in Ghidra is **not a function**: it is the 21-entry packed table
of `svc #N` stubs (`0x119d94..0x119dbc`). Ghidra labels every `bl` into it as `FUN_00119d94` and
the decompiler stops at `0x119dcc`. Call targets must be read from the raw code. The
`r3` argument is an op code (`0x1e`, `0x2d`, `0x2e`).

**Panel command set (MIPI-DCS).** The driver sends standard DCS commands through `entry(cmd)`
(command goes to `+0x14`, with ctrl `|1`). Commands used:

| Cmd | DCS name | Where |
|---|---|---|
| `0x2a` | CASET (column window) | `FUN_00119be4`, then 4 data bytes via the raw path |
| `0x2b` | PASET (row window) | `FUN_00119be4`, then 4 data bytes |
| `0x2c` | RAMWR (start pixel write) | `FUN_00119be4`, then the blitter `FUN_001197d4` |
| `0x2e` | RAMRD (read pixels) | `FUN_00119814` |
| `0x36` | MADCTL (rotation/mirror) | `FUN_00119cc0(mode, ...)`; `mode` < 6 goes through a jump table |

**MADCTL table (`FUN_00119cc0`, resolved).** `mode` is stored at `DAT_00119d8c` and dispatched
through a `tbb` table at `0x119ce0` (targets `+2*byte`). Each case writes a MADCTL value to the
stack word, then the common tail sends `0x36` with that byte raw:

| mode | MADCTL | target |
|---|---|---|
| 0 | `0xC8` | `0x119ce6` |
| 1 | `0xA8` | `0x119d0a` |
| 2 | `0x48` | `0x119cf2` |
| 3 | `0xE8` | `0x119cfe` |
| 4 | `0xE8` | `0x119d16` |
| 5 | `0x88` | `0x119d22` |

These are the standard DCS rotation and mirror bits. The state byte `DAT_00119d88` (values 2, 3,
5) is the same rotation state used by `FUN_00119be4`. Modes 4 and 5 both reuse the `0xE8`/`0x88`
family, so the mapping is not one-to-one.

**Interface (CONFIG.TXT).** `MFP_LCM_D0..D7_PIN` (pins 0–7), `MFP_LCM_RS_PIN` (8),
`MFP_LCM_CE_PIN` (43), `MFP_LCM_RDB_PIN` (10), `MFP_LCM_WRB_PIN` (11), `MFP_LCM_RST_PIN` (21),
`MFP_LCM_BL_PIN` (22), `MFP_LCM_BL_PWM` (4). This is an **8-bit parallel 8080-style bus**, which
matches the byte-wide FIFO writes at `+0x14` and the raw-byte path in `FUN_00119726`.

**Draw sequence**
1. `FUN_00119be4(rect)`: rect is `{x, y, w, h}` as bytes at offsets 0, 2, 4, 6. It sends
   CASET `x..x+w-1` and PASET `y..y+h-1` (remapped by the rotation state at `DAT_00119d88`:
   values `2`, `3`, `5` swap or reflect the axes), then RAMWR.
2. `FUN_001197d4(buf, npix)`: pixel data, RGB565 converted as described above.

**Init.** The driver's `entry(p)` only sends one command byte plus ctrl. The full panel
bring-up (SLPOUT `0x11`, COLMOD `0x3a`, DISPON `0x29`) is **not** in `DRV_LCD.DRV`. It must be
in the caller, another driver, or the UI app. This is the next thing to find.

**Literal references across the unpacked firmware** (`work/fw_unpack`, 4-byte little-endian
searches):
- `0xc01a0000` appears only in `DRV_LCD.DRV` (4 times). Supports it being the LCD block.
- `0xc0071000` and `0xc0070208` also appear only in `DRV_LCD.DRV`. Likely clock or pin setup
  for the LCD, not confirmed.
- `0xc01c0000` appears in many modules (`KERNEL.DRV`, `KEY.DRV`, `MANAGER.AP`, `BTENGINE.AP`,
  `CARD.DRV`, `TOOLS.STY`, and others). It is a shared block, not the panel.
- Panel bring-up commands (`0x11`, `0x3a`, `0x29`) are immediates, so a literal search cannot
  find their sender. Not found yet.

**Peripheral map (resolved from the literal pool; capstone decode with PC-relative `ldr`
resolution, 29 literals, `DRV_LCD.DRV` code file `0x800..0xecc`)**

| Block | Used for (from the driver's code) | Confidence |
|---|---|---|
| `0xc01a0000` | LCD controller: `+0x00` ctrl, `+0x10` cmd/addr, `+0x14` data FIFO, `+0x34` timing | high (only in this driver, exact FIFO use) |
| `0xc01c0000` | LCD power/mode: bit `0x10000000` (on/off, set/cleared by `FUN_0011994e`/`FUN_00119936`), bits `0x700` (mode in `FUN_00119966`); `0xc01c0204` bit `0x800` | medium |
| `0xc0070000` | display/frame engine: `+0x200` frame word `0x9600` (= 240 × 160, half of a 240 × 320 canvas; see resolution note), `+0x204` enable bit, window word `0x4000400` or `0x20002` | medium-high |
| `0xc0070208` | framebuffer address register (written by `FUN_001199e4`, which maps RAM to bus address) | medium-high |
| `0xc0071000` | LCD timing/mode table: `FUN_00119966` writes `table[DAT_001199c8]` here | medium |
| `0xc0001000` | clock/reset block. `DRV_LCD.DRV` uses only `+0x00` (clears bits `0x132` and sets bit 0 around each blit) and `+0x34` (divider `(old & 0xfffffcf0) \| 0x200 \| (div-1)`, `div` = smallest 1..12 with `param/div <= 0x1e`). It never touches `+0x08`. | medium |

**Clock gate (`0xc0001008`).** `DRV_LCD.DRV` does not enable its own clock, and its panel
sequence does not touch `0xc0001008`. Three writes exist in the boot path:
- `KER_INIT.BIN` file `0x2c0..0x2ce`: pulses bit `0x1000000` in the `0xc0000000` block
  (clear, then set). `0x2fc..0x306`: `0xc0001008 |= 0x1000000`.
- `KERNEL.DRV` file `0x29c..0x2a6`: `0xc0001008 |= 0x8000`.
- `KERNEL.DRV` file `0xc00..0xc08`: `0xc0001008 |= 0x1000000`.

So `0x1000000` is set during boot by both `KER_INIT` and `KERNEL.DRV`, which suggests a global
module-clock enable covering the LCD. The reference code (`ref/`) does not name these bits, so the
exact LCD bit is still not proven.

**Framebuffer base options:** `FUN_00119a36(sel)` picks `0x306700` (sel 0) or `0x304f00` (sel 1),
mapped through `FUN_001199e4` into the `0x17xxxxxx` window.

**Panel power sequence (found, file `0x1d18`).** This function is not in the extracted code
segment (see the warning below). Its first argument selects the path, and the helpers are thunks:
`0x1df8` = `entry(cmd)` (byte write to the FIFO), `0x1de4` = svc `0xf` with `r0` as milliseconds,
`0x1dee`/`0x1e02` = `FUN_00119b7c`/`FUN_00119baa` (begin/end of a transaction).

- **On path** (`arg == 1`): delay 200 ms, `0x29` DISPON, delay 200, delay 200, `0x11` SLPOUT, end,
  delay 0x1d, then `0x1c42(1)` (display-engine enable: sets `0xc0070000` bit `0x2000000`).
  The order is DISPON **before** SLPOUT, which is not standard DCS. Confirm on hardware before relying on it.
- **Off path** (`arg != 1`): `0x1c00(0)`, `0x1c42(0)`, `0x28` DISPOFF, delay 10 ms, `0x10` SLPIN, end.

`0x3a` (COLMOD) is not sent by this driver. No module carries the `0xc01a0000` literal besides
`DRV_LCD.DRV`, so the caller of `0x1d18` is still unknown (it is not one of the 8 exports).

**Resolution.** `0x9600` = 240 × 160 is written as the frame word, but it is half of 240 × 320. Most
UI resources (`MAINMENU.STY`, `COMMON.STY`, `RECORD.STY` and others) carry a `240x320` record, and
`128x160` appears in many of the same files. The likely panel is **240 × 320**, with 240 × 160 a per-frame
band or half-frame. Not confirmed by a datasheet; the question is open.

**Warning: code outside the declared segment.** `DRV_LCD.DRV` is 0x2400 bytes, but the yqhx
header declares only code `0x800..0xecc` (runtime `0x119700`) and data `0x1000..0x1050`. The panel
function at file `0x1d18` is outside both, so its runtime load address is unknown. This is the same
trap that crashed the MAINMENU stub (see 90 §10).

**Scan results (static).** A full BL/B.W scan of `DRV_LCD.DRV` finds no branch to `0x1d18`. The
panel code calls its own helpers (`0x1c00`, `0x1c42`, `0x1de4`, `0x1dee`, `0x1df8`, `0x1e02`), so
the `0x1800..0x2400` region is one internal blob. Those calls are PC-relative, so the blob base can
be any value. The absolute thunks at `0x1dee..0x1e02` load runtime targets in `0x119xxx`.
Conclusion: `0x1d18` is entered from outside the module (a kernel or app call, possibly by
pointer). None of the 8 export pointers reach it.

**Still open**
- Find the runtime base of the `0x1800` blob (the yqhx `extra` entry has no base) and the external
  caller of `0x1d18`. Likely a runtime pointer set by the loader or kernel, not in the static image.
- Confirm the on-path order (DISPON before SLPOUT) on hardware, or find a corrective sequence.
- Confirm the `0xc0001008` bit that gates the LCD, by a runtime test rather than static analysis.
- Confirm the panel size (240 × 320 vs. the 240 × 160 band) with a datasheet or a known-good draw.

## On-device LCD probe (attempted, no result yet)

`src/probe_lcd.s` is a HELLO-layout app. Its `probe_run` copies 5 peripheral blocks of 10 words
(`0xc0001000`, `0xc01a0000`, `0xc01c0000`, `0xc0070000`, `0xc0070200`) into the app buffer at runtime
`0x200014`, after a magic word `0x50524f42`. It is read-only. `./adfu read_mem` cannot read
peripheral addresses directly (they alias SRAM), so the app is the only way to see those registers.

Result on device (`work/probe_cfw.bin`): after running the Hello test from the Tools menu, the buffer
at `0x200014` read back as `0x00001295`, not the magic. The probe did not produce output, or the
buffer was overwritten or never mapped. Causes are not separated yet.

`src/probe_pat.s` (`build/probe_pat.elf`, image `work/probe_pat_cfw.bin`, CFW V1.1, built and
checked, **not flashed**) writes the magic and 50 words `0x41500000+i` with no peripheral access.
If the pattern reads back, the app runs and the readback path works. If it does not, the app never
ran. That decides between the hypotheses.

**Pattern probe result (`work/probe_pat_cfw.bin`, flashed, verified):** after the Hello test,
`./adfu read_mem 0x200014 0xcc` returned code/stack bytes (`9512 0000 c548 0000 ...`). It contained
neither the magic `0x50524f42` nor the pattern `0x41500000+i`. `read_mem 0x14 0xcc` returned identical
bytes, so `0x200014` aliases SRAM offset `0x14` (READRAM masks to the 256 KiB window). The app's
buffer was never written. The Tools launch either never calls the app's entry, or the app is reset
before it writes. After the app runs, the device drops off USB and needs a replug.

**Loop test result (`work/probe_loop_cfw.bin`, CFW V1.2, flashed, verified):** the app's first
instruction is `b .`, so an entry call would freeze the device. Running the Tools "Hello test" entry
pauses briefly and returns to the menu. The device did not freeze, so the HELLO entry is not called
from the Tools launch. The launch path, or the app id to module mapping, is wrong (Tools → app id 13,
see the menu notes above). Next: find how MANAGER.AP maps the app id to a module and entry before
building any more probes.

## MANAGER.AP run path (static, partial)

`MANAGER.AP` is 22528 bytes (`0x5800`). Declared segments: code `0x2800..0x2a18` (runtime `0x113600`),
data `0x3000..0x3008` (runtime `0x113818`). The declared code is only the standard AP entry
prologue (svc `0x10`, svc `0x0f`, svc `0x10` with `r3=0x0d`). It contains no run-app dispatch.

The module name table (12-byte stride, index = app id) starts at file `0x4824` ("music.ap"; "user2"
at `0x48c6` = id 13). That is **outside** the declared segments. The same mismatch appeared for
`DRV_LCD.DRV` (see the DRV_LCD section). The run-app request handler and the table consumer are
therefore likely in the undeclared part of the file, or in the kernel. Not yet located.

Consequence for the HELLO test: the Tools launcher posts `0x0201` with app id 13. The loop test
showed the HELLO entry is never called, so the request is not reaching HELLO's entry through this
path. Check the undeclared part of `MANAGER.AP` (and `TOOLS.AP`'s launcher) before assuming the
module header is at fault.

## Run-app request path (static, partial)

- Launch request: Tools launcher stub (TOOLS.AP, 48 bytes) sends `movw r0,#0x0201` and
  `movs r0,#13` (app id), then returns 0x8015 so Tools exits.
- MANAGER.AP app-id name table at file `0x4824`, 12-byte stride (index = app id); id 13 = `user2`.
  That table is outside the declared yqhx code segment (same situation as DRV_LCD `0x1d18`).
- Searches (read-only): no `movw #0x0201` in MANAGER.AP; the word `0x00000201` appears in
  `BT.AP`, `BT_BQB.MCG` and `UNICODE.FON` only; the string `user2` appears only in MANAGER.AP.
- The code that reads the name table and dispatches the request has **not** been found.
  It is not in MANAGER's declared code, and no literal in MANAGER points at the 0x0201 request.

### MANAGER.AP undeclared region (static, partial)

- Undeclared region file `0x2a18..0x5800` is mostly zero padding. Real code and data spans
  start at `0x2ff8`, `0x37f8`, `0x3bf8`, `0x3ff8`, `0x43f8`, `0x47f8`, `0x4bf8`, `0x4ff8`, `0x53f8`.
  It is outside the declared yqhx code segment, so the runtime base is unknown. File offsets are
  used below, and relative `bl` targets are base-independent.
- File `0x4800`: a helper `push {r4,r5,r6,lr}`, computes `idx*3` (`r4+r4<<1`), makes
  `r1 = base + idx*12` (a 12-byte module-table entry), sets `r2 = 0xc`, `r3 = 0`, and calls a thunk at
  `0x4820` (`movw ip,#0x3737; movt ip,#0x11; bx ip`), which jumps to runtime `0x113737`.
- The literal used for `base` at `0x481c` is `0x1e0b752a`, which is not a valid table pointer. The
  table base is therefore still unknown. Strings are offset from my earlier estimate: `music.ap`
  starts at `0x482a`, not `0x4824`.
- `0x113737` maps to file `0x2937` in MANAGER's declared segment, but that address is data, not code.
  So the target is in another module, or the mapping is different. Not resolved.
- No `bl` to `0x4800` exists in the undeclared region (grep of the disassembly). The caller is not
  found in MANAGER.AP.

- **Resolved (correction):** runtime `0x113737` is the Thumb entry of `0x113736`, the packed
  SVC stub table (file `0x2936`: `svc #0x10, #7, #9, #0xa, #8, #1, #0x41, #0x43, #0x45, #0`). So the
  thunk at `0x4820` jumps to **`svc #0x10`**, and the helper at `0x4800` is a wrapper that calls
  `svc #0x10` with `r2=12` (buffer size) and `r3=0` (op), passing a pointer into the 12-byte table entry.
  The name table is therefore read by the kernel through svc 0x10, not by MANAGER's own code.
  The `movw ip,#0x3737` thunk pattern appears only in MANAGER.AP (7 copies: file `0x3c62`, `0x4106`,
  `0x44a0`, `0x4820`, and more).
- Consequence: the run request (`0x0201`, app id 13) is handled by the kernel's svc dispatcher, which is
  still unidentified. The next lead is the kernel SVC dispatcher and the svc 0x10 op table.

### SVC dispatcher search (negative results)

Looked for the code that reads the svc number and dispatches it (Thumb `svc` reads the return
address minus 2, so the pattern is `[lr, #-2]`, `[lr, #-4]`, or `lr`-relative loads followed by a table branch):

- `KERNEL.DRV`: declared code (file `0x200..0x4194`, runtime `0x119f80`) has no `svc` and no `lr`-relative
  load. The `extra` blob (file `0x6600`, size `0xa200`) has one `tbb` (file `0x984c`), which is an
  init/config routine (indexed writes), not a dispatcher.
- All other `work/fw_unpack` modules: `lr, #-` hits are misaligned decodes, not dispatchers.
- `capture/rom_0_64K.bin`: no matches. `capture/hal_115000.bin` (12 KB runtime dump at `0x115000`): no matches.
- Conclusion: the SVC dispatcher is not in any captured image that has been decoded as Thumb code.
  It is likely in a runtime region that was not captured, or it is reached through an exception vector
  whose table is not in the captured images.

### SRAM dump for the SVC dispatcher (negative result)

- Captured `capture/sram_100000_40000.bin` (256 KiB, `adfu read_mem 0x100000 0x40000`) while the
  device ran `work/probe_loop_cfw.bin`. Device addresses equal `0x100000 + file offset`.
- Non-zero spans: `0x100000..0x111000`, `0x113000..0x121000`, `0x130000..0x138000`.
- Runtime `0x119f80` (KERNEL.DRV declared code base) is **zero** in the dump. KERNEL.DRV code is not loaded there.
- Runtime `0x110000` holds a different module (its first 16 bytes do not match MAINMENU.AP `0x4800`).
  Modules load at the same base and overwrite each other, so the dump shows the running app (the probe), not the kernel.
- No declared code from KERNEL, MANAGER, DRV_LCD, or MAINMENU matches the dump verbatim.
- Conclusion: a dump taken through ADFU shows the last-loaded module only. To see the kernel, the dispatcher
  must be captured while stock firmware runs, and ADFU reads may not reflect that state.

## Live code execution test: SETTING.AP overwrite (result)

- Image: stock `lfi_repaired.bin` with SETTING.AP code (file 0x2800..0x2a34, runtime 0x110000) replaced by a single `b .` at the entry. Source `firmware-re/src/loopprobe_setting.s`, image `work/loop_setting_fw.bin`. Diff vs stock: SETTING AP only, 493 bytes.
- Flashed on all 11 blocks (block 0 last), verified.
- Result: PLAY on Setting in the main menu froze the device. The device rebooted by itself 5-10 s later.
- Interpretation: our entry does run when the stock menu launches the Setting app (id 10). The reboot after 5-10 s is most likely the stock watchdog firing because nothing kicks it while our loop runs. This is an inference, not verified. The watchdog kick register is `0xc003001c` (from 10-device.md).
- Consequence: a looping probe recovers without a replug. This gives a timed-return path for the probe, which is the first step of the watchdog recovery plan in `firmware-re/work/plan_live_probe.md`.
- Still open: whether SRAM/DRAM survives the reboot (needed to read a RAM log back afterward), and the exact watchdog timeout.

## FAT32N.DRV export table (static, partial)

- Module: `work/fw_unpack/FAT32N.DRV`, type 0x40344. Code file 0x800..0x2a6c, runtime 0x301200. Data file 0x3000, runtime 0x202f00. Export table at runtime 0x302f74 (file 0x2574), mixed with tag words.
- Export code pointers (Thumb): 0x3013b8 (command dispatcher), 0x301788, 0x301a80, 0x301774, 0x3014f8, 0x301782.
- Export 0x3013b8: `(ctx r0, cmd r1, r2, r3)`. Command range is `cmd - 0x80`, 0..5 through a tbb table at 0x3013d0 (targets `0x3013d4 + 2*t`):
  - 0x80 -> 0x3013da: checks `ctx[0x85] == 0x70`.
  - 0x81 -> 0x30140a and 0x82 -> 0x3013ee: index 8-byte records at `ctx + 0x78` (file/dir entry lookups).
  - 0x83 -> 0x301420: calls 0x3029b8.
  - 0x84 -> 0x301434: sets up a 0x7c-byte record.
  - 0x85 -> default/table entry.
- Which command is write is NOT yet determined. The caller ABI (what `ctx` is and who calls the export) is also unknown.
- Ghidra dump: `work/fat32n/ghidra_dump.txt` (29 functions; export entries are not auto-named by Ghidra, so these were read with capstone).
- Still open: name 0x3013b8's handlers, identify the write handler, identify the caller that passes `ctx`, and the svc numbers an app uses to reach this driver.

### FAT32N.DRV write-path candidates (static, unconfirmed)

- Dispatcher commands read again: 0x81 checks a per-slot record (`ctx + 0x78` index, 8-byte stride, field at +0x34) and returns busy or ok. 0x84 clears a 0x7c-byte record through `0x302062`. 0x83 calls `0x3029b8` (a check that sets state 0x70). None of these is a write.
- `FUN_00301904(ctx, pos, count, buf)`: count-based transfer. `count & 0x80000000` selects a mode. It calls `FUN_00302400`, `FUN_00302360` (path/context resolve) and `FUN_003029aa`. This is the best candidate for the data transfer (read or write); its direction bit is not yet decoded.
- `FUN_00302a1c(ctx, name16, arg)`: if the name starts with 0xFEFF (UTF-16 BOM), it calls `FUN_00301904` and then `FUN_003025b8`. Otherwise it resolves a name through `FUN_00302062(path, name, 0xb, 2)` (11-byte 8.3 name). Candidate for open/create by name.
- Caller of the export table (the app-side call path) is not yet found.

### Correction: FUN_00301904 is a directory-entry matcher, not a transfer

- Decoded: it resolves the context, reads the entry's attribute byte (`& 0x10` = directory), and compares the entry's name against wildcard markers 0x2a2a (`**`), 0x642a, 0x662a, 0x4141. It returns the matched cluster or zero. It does not write data.
- It is removed from the write-path candidates. The data-transfer routine is still not identified.

### FAT32N.DRV sector I/O imports and debug strings (static)

- Sector I/O is not implemented in FAT32N. Five indirect calls (`ldr.w ip,[pc,#..]; ldr.w ip,[ip]; blx ip`) at runtime 0x301dc4, 0x301e32, 0x301eda, 0x302312, 0x3024da all load the same import slot at runtime 0x202f38 (data file 0x3038). The slot is zero in the file, so the loader fills it at runtime. It is the lower-layer block read/write routine.
- Argument shapes seen at the call sites (r0..r3, [sp]):
  - 0x301e32: r0 = LBA (cluster-derived sector + partition offset), r1 = buffer = base + (sector << 9), r2 = sectors-per-cluster field (`ldrh [r4,#0x10]`), r3 = 0, [sp] = ctx value.
  - 0x301eda: r0 = LBA, r1 = buffer, r2 = count from [sp,#0xc], r3 = 0.
  - 0x301dc4: r0 = ctx (r6), r1 = buffer from [sp,#0x18], r2 = count (r7), r3 = 0, [sp] = ctx value.
  - 0x3024da: r0 = LBA (r8), r1 = literal, r2 = 1, r3 = 0, [sp] = r6.
  - 0x302312: r0 = r5, r1 = literal, r2 = 1, r3 = r8, [sp] = r7.
- Direction (read vs write) is not encoded in r3 at these sites: r3 = 0 is common to both paths. The read/write flag is probably decided by the callee or by a separate global. Not yet confirmed.
- Debug strings in the FAT32N extra blob (file 0x5024..0x5078), referencing FAT globals by name: `drv_sector_offset:`, `disk:`, `g_card_para:`, `card_write_flag:`, `sc fat:`. These are print labels in a debug path, not a symbol table. They show that FAT32N has a `card_write_flag` global, so writes are gated by a flag. Where that flag lives and who sets it is not yet found.
- Same debug strings appear in FAT16N.DRV, FAT16S.DRV, FAT32S.DRV (they share the code). Not found in CARD.DRV or CARDS.DRV.

Open: the provider of slot 0x202f38 (which module's function is written there by the loader), the direction flag, and the setter of `card_write_flag`.

## RECORD.AP svc call sites (static, partial)

Import stub table at RECORD file 0x2c60..0x2c86 (same order as FAT32N). Each stub is one `svc #N`
entered with `bl`. Call sites (file offset, svc, r3 op code set just before the call):

| site | svc | r3 (op) | note |
|---|---|---|---|
| 0x280c | 0x10 | 0x10 | AP entry: index/query |
| 0x2830 | 0x0f | 0x33 | scene registration |
| 0x283e | 0x10 | 0x0d | body |
| 0x284e | 0x10 | 0x11 | |
| 0x285a | 0x0f | 0x34 | |
| 0x288a | 0x10 | 0x0e | |
| 0x2922 | 0x0b | 0x11 | |
| 0x29f2 | 0x10 | 0x0b | |
| 0x2a2a | 0x40 | (none set) | args r0=[global], r1=0x0b, r2=global+0x44; result <0 -> error 0x801c |
| 0x2ad8, 0x2b26, 0x2b3c, 0x2b66, 0x2b76 | 0x10 | 0x0b | |
| 0x2b9a | 0x11 | 0 | |

Plus a direct `svc #0x10` at 0x15c70.

Reading: svc 0x10 is a generic op API selected by r3 (0x0b, 0x0d, 0x0e, 0x10, 0x11 seen). svc 0x0f
takes r3 0x33/0x34 for scene registration. The file-write operation is not identified: it is probably
an r3 op of svc 0x10, or the svc 0x40 path at 0x2a1c (result 0x801c on error). The svc dispatcher
(handler table) is still not located, so op meanings are unconfirmed.

### RECORD.AP svc 0x40 path and far thunks (static)

- Function at 0x2a1c: `obj = *0x200294; bl svc40(obj, 0x0b, obj+0x44)`; result < 0 -> returns 0x801c. Otherwise checks `*(*0x200294 + 0x48) == 3` and a flag, then calls 0x2ea6 / 0x2eb0 and writes status 0x861b to the global at 0x2002f0 +0x16. Status/state path, not a file write.
- Thunks at RECORD file 0x2ea6, 0x2eb0, 0x2eba, 0x2ec4 are `movw ip,#lo; movt ip,#0x1882; bx ip` with targets 0x18821ce5, 0x18821ba5, 0x18821925, 0x18821ca5. These are outside every declared module segment (module code is at 0x110000). They look like import slots that the loader must patch. Their identity (and the real record/file write, if these are it) is unresolved and needs the import-fill routine.
- Search for the far-thunk import fill (static, negative): `movt ip,#0x1882` appears only in RECORD.AP (5 sites, thunks at 0x2ea6..0x2ec8) and VIDEO.AP (4 sites). Across fw_unpack, 0x1882xxxx words occur as scattered data (24 distinct values; most in UNICODE.FON font data, plus MUSIC/PLAYLIST/RECORD at 0x1010 and 0x7d18..0x7d20). No table or loader code that fills these slots was found in the stock modules, so the import resolver is not identified. The write path remains unidentified.
