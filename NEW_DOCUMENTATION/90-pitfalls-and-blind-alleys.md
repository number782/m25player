# 90 — Pitfalls, blind alleys and superseded claims

> Read this before trusting an old note or repeating an experiment. Each entry is
> **"what looked true → what was actually true"**.

## 1. Architecture and disassembly

| Trap | Truth |
|---|---|
| The chip is MIPS because Actions used MIPS | **ATJ2157 is ARM** (chip id `0x3051`). ATJ2127 is the MIPS sibling. |
| Count decoded instructions to pick an architecture | Useless: capstone's ARM and MIPS decoders accept almost any 4-byte word. Use **branch sanity** (do branches land inside the segment?). MIPS produced **zero** plausible in-segment branches on every component. |
| "ARM16" is a separate Ghidra language | There is no separate ARM16 language. Thumb is the same 32-bit ARM language with the internal `TMode` context register set to 1. |
| `ARM:LE:32:v5` is fine for the Boot ROM | Plain `v5` has **no Thumb support**, so `0xb570`/`0x4770` decoded as garbage ARM. Use `ARM:LE:32:v5t` (or `v6`). |
| The Boot ROM starts with a vector table | The first `0x100` bytes are a **data table**; code starts at `0x1C0`. The `0x00` vectors are not a real exception table. |
| capstone 4 API works | capstone 5 only: `Cs(arch, mode)`, `md.detail = True`, `.mnemonic`/`.op_str`. `md.skipdata = True` is needed to walk data islands. |
| `extra` is a 3-tuple like `code`/`data` | `extra` is **only `(file_offset, size)`**; there is no runtime base. |
| `init`/`exit` are always sane code addresses | They are opaque for some drivers (`UHOST.DRV` has `init=0x12024c00`, `exit=0x120a4c00`). |
| `code_size` bounds the module | It does not. Real code and literal pools continue past the declared segment (`FWUPDATE.AP`). |

## 2. USB / ADFU

| Trap | Truth |
|---|---|
| Mass-storage and ADFU product IDs are unrelated | Mass-storage PID = ADFU PID + `0x2b`. |
| Raw bulk writes work in mass-storage mode | The kernel owns interface 0; writes fail with EIO until the kernel driver is detached and the interface claimed. |
| SCSI INQUIRY returning `status=2` is a bug | It is expected: INQUIRY lives in the firmware's USB driver, not the Boot ROM. |
| `0xcc`/`0xcb` reset works from ADFU too | They are implemented by normal firmware (`UDISK.AP`). ADFU→mass storage is **impossible via CDBs**; power-cycle instead. |
| The device stays in ADFU after a command | It reboots out of ADFU when the session ends. Run the **whole** chain in one `actions_dump` invocation. |
| `READRAM` can read the Boot ROM / NAND | It is address-masked: `0x0`, `0x80000`, `0x100000` all alias the same 256 KiB SRAM window. Use the `adfus` stub. |
| `simple_switch` is harmless when adfus already runs | Do not `simple_switch` an already-running adfus; write the payload to `0x11e000` and `exec` it. |
| A long `exec` is always safe | The observed reset during a long operation happened while the unit was in the bad-firmware ADFU recovery loop; the ROM retries boot and returns to ADFU every ~30–40 s. This is not a general limit on a healthy flash session. If firmware is bad and the unit is in that loop, long operations can be interrupted; otherwise don't infer a 2 MiB operation limit. |
| The USB `-71`/EPROTO storms were a cable fault | They happened because the device was not in a data mode. **Plug in while the device is powered on** to get mass storage; ADFU needs the boot mode/reset sequence. |
| Normal mode charges only | Wrong: it was plugged in while powered off. Powered-on plug-in enumerates mass storage. |

## 3. Reading

| Trap | Truth |
|---|---|
| A read returned plausible data, so it worked | A failed read leaves the destination untouched. **Poison the buffer first** and check the poison was overwritten. |
| Any SRAM buffer works for NAND DMA | DMA only lands in `0x11a000..0x11bfff`. Buffers at `0x11c000`/`0x11a800` receive nothing; zeros there mean a wrong buffer, not a failed read. |
| `nand_read`'s return code is a success flag | It is not. It can be `1` on good data, and `0x3f0000` appears on good reads too. Judge by content. |
| `nand_init()` is enough before reading | It is not. `read_mbrec()`, watchdog clear, the `0x38`/`0x0` register setup and `nand_reset()` are also required. |
| `wait_bits(reg, 1<<31, 0)` proves an operation ran | It returns success instantly if bit31 is already clear. Poll for bit31 to **assert first**, then clear. |
| An erase that "returns 0" succeeded | Vacuous: a never-started FSM also leaves bit31 clear. |
| Reading back into the same buffer that held the write pattern verifies a write | No: a failed read leaves the pattern there. Use a separate, pre-zeroed buffer. |
| LFI directory offset is a byte offset | It is a **page number** (`byte offset = page * 512`). |
| The LFI always starts at physical block `0xfe0` | Physical placement changes when blocks are rewritten/retired. `find_lfi` resolves `ff 40 <n>` tags; never hardcode. |
| The vendor driver reads the whole image linearly | With the BREC-derived chip record, reads past 2 MiB return a wrong fixed block. Address blocks individually or fix the record. |
| `read_mem2` is stateless | The copy helper runs at `0x11e000`; if a read returns stale data, reload the payload (or replug) before retrying. |

## 4. Firmware format and patching

| Trap | Truth |
|---|---|
| `CONFIG.TXT` can be overwritten in place | It is GB18030 and the active line has a trailing comment. **Shift** the remainder and reclaim space from the zero padding, or the comment is eaten. |
| There is room to append a new app | The image is full: the last data byte is at the end. Reclaim `KERNEL.DRV`'s trailing 512-byte zero page instead. |
| Fixing a file is enough | Every per-file checksum, the directory checksum (`0x10`) and the head checksum (`0x1fe`) must be recomputed. `scan_lfi` must be clean. |
| UI strings can be found by name | They are addressed by **numeric id**. `s_open_failed`/`opening_failed` appears nowhere; the message is shared framework text. |
| The Tools menu does not exist on this build | It does, but it is **mode-dependent**: it appears when the SD card is absent; with a card the player menu is shown. |
| "Auto upgrade" is the firmware updater | It depends on context. It is the library rescan in one configuration, but with `UPGRADE.HEX` on the **internal** volume it launches the updater (the browser lists internal storage only, not the card). |
| An app id automatically gets a menu label | The id → label mapping is **not established**. |

## 5. NAND writing — every theory that died

The final truth: writing works through the **vendor flash driver with a patched header**; the
hand-rolled register path never did.

| Theory / attempt | Result |
|---|---|
| The chip is write-protected (`status bit 7`) | **Wrong.** `0xE0` is the idle status; a known-good read returns it too. |
| `nand_power()` combinations gate writes | All six combinations return `0xE0`; none changes anything. |
| A config-indexed pad gates writes | Pulsing pad `0x12` with the firmware's own value `0x3029` had no effect. |
| Some GPIO drives `/WP` | All 48 pins, high and low, leave status `0xE0`. |
| Range protection explains failed erases | Erase fails identically on every block, including next to the LFI and out-of-range blocks. |
| "Needs a clean start" (cold boot, erase first) | Tested and **disproved** as the cause of the hand-rolled failure. |
| The erase address form is wrong | Blocks `0x800/0x801/0x1000/0x1f00/0x2000` behave identically. |
| The read path doesn't transfer data | **Wrong** (retracted): a poisoned buffer is fully overwritten; the earlier zeros came from a buffer outside the DMA window. |
| The hand-rolled erase sequence is correct but incomplete | The FSM asserts, completes, and reports fail (`0x0f01`); content never changes. It never produced a successful write; the exact missing piece is not established. The vendor driver is the working path. |
| The A02 vendor driver "faults on this unit" | **Wrong.** It hung because the production preparation was skipped: no `nandhwsc` scan, no chip record at `0x125400`, and the driver was called at its base instead of `+0x200`. |
| The chip record can be fabricated | It cannot be guessed, but ours is authentic: `capture/brec0.bin[0x80:0x100]`, byte-identical to the record in live RAM. |
| The manufacturer byte selects the driver (`0x2c` → `fwscf649`) | The chip record's type byte says **`fwscf644`** (`rec[22] & 8 == 0`). 644 is the driver that initialises and works here. |
| Loading the stock driver is enough | No. Its header has zero sizes and an all-zero pin table. Patch `+6:8 = 0xad`, `+8:12 = 0x5619`, `+128:192 = brec[0x40:0x80]` → `work/fwsc644_patched.bin`. |
| `write_flash <sector> <offset> …` writes from `<offset>` | It does **not** advance the source pointer; it sends from the file start. `dd` each chunk into its own file and pass offset 0. |
| A "verified" write proved the path | False control: it rewrote identical data. A write only proves itself when read-back **must** change. |
| A failed erase leaves the controller as it was | A failed erase can wedge it; later reads may be stale/misaligned until re-initialised. |
| The image was erased by the erase experiments | It was erased by an early `write_flash` that executed **driver header bytes as code** at `0x11e400`, before the load protocol was known. The deliberate `0xC0` writes were not responsible. |
| NAND writes are impossible (the m25 doc's conclusion) | **Superseded.** The unit was repaired by writing blocks 2..10 through the patched driver, and the primary image was verified byte-exact afterwards. |
| The driver's block map works for a full-image read | Past 2 MiB with the BREC record it returns a wrong block. Per-block addressing is the workaround. |

## 6. UPGRADE.HEX

| Trap | Truth |
|---|---|
| `UPGRADE.HEX` is a raw LFI image | It is an **FWU v3 container**: sector 0 + block A + block B + encrypted AFI (`FWIMAGE.FW`, `FLASH_ID.BIN`). |
| `FWDEC.AL`'s constants are dummy placeholders | **Wrong** (retracted): `FWU_SIG`/`FWU_SIG2` are real and match the public implementation. |
| `file opening failed` is a container/format problem | It is independent of file size, content, header fields, volume, companion files and LFN vs 8.3. It happens before parsing. |
| The validator proves the new image was written | It reads sector 0 back from the device and compares it against itself, so it passes whether or not a write happened. |
| The 10 % failure wrote ~1.1 MB | The flash was byte-identical afterwards: **nothing was written**. The failure is in staging/write, not NAND programming. |
| More container work will fix it | The container is correct and accepted. Stop; the open problem is the write path. |
| An A02 envelope can't be reused | It can: the ECIES private key travels inside block B, so the envelope is image-independent. |
| Old raw-LFI attempts are harmless to keep around | They are in `work/old_raw/` for a reason: copying one to the card produces the misleading `file opening failed`. |

## 7. Superseded claims by document

| Document / section | Superseded by | Correct now |
|---|---|---|
| `m25-PORT-DOCUMENTATION.md` §0/§7.1/§7.2/§8/§12 ("NAND cannot be programmed", "vendor driver faults") | notes 80, 81 §86 | NAND writes work through the patched vendor driver; the unit was repaired. |
| `m25-PORT-DOCUMENTATION.md` §9 (WP row) | notes 70 §60/61 | `0xE0` is idle status; there is no WP indication. |
| `m25-PORT-DOCUMENTATION.md` §7.3 ("the contradiction") | notes 81 §86 | Resolved: the driver was never loaded correctly. |
| `70-hello-menu.md` §14 (`UPGRADE.HEX` ≈ LFI) | §24, §45, §63 | It is an FWU container. |
| `70-hello-menu.md` §19–20 ("no Tools menu", "auto upgrade is a rescan") | §23, §32 | Tools appears without a card; the SETTINGS action can launch the updater. |
| `70-hello-menu.md` §24 ("inert stub") | §45, §63 | The decoder constants are real. |
| `70-hello-menu.md` §51 (`/WP` root cause) | §60, §61 | Retracted: misread idle status. |
| `70-hello-menu.md` §60 conclusion 2 ("transfer not landing") | §61 | Retracted: poisoned-buffer test proves it lands. |
| `70-hello-menu.md` §83 ("dispatcher returns early for sector != 0") | §85 | It calls the writer first; the hang is inside the page loop. |
| `50-disassembly.md` ("Ghidra has no 16-bit ARM") | `60-ghidra-arm-mode.md` | Thumb is supported via `TMode`. |
| `00-device.md` (chip family candidates) | later notes | ATJ2157 confirmed. |
| `10-adfu-protocol.md` ("RAM read/write not implemented") | later work | Implemented in `actions_dump`/adfus. |
| `30-firmware.md` "Next steps" | later notes | Most are done or superseded. |
| `MASTER_NEXT_STEPS.md` checkboxes | later notes | Several "open" items were completed or invalidated; use this documentation set instead. |
| `81-device-state-and-recovery.md` opening ("partly erased, recovery plan") | §86 | Recovered; the unit boots normal firmware. |

Note: `m25-PORT-DOCUMENTATION.md` exists twice (project root and `firmware-re/`) with identical
content (md5 `0b40bea3…`).

## 8. Reference material that does not describe this device

`ref/` is read-only upstream material. Do not transfer its hardware conclusions:

| Document | Why it is not this unit |
|---|---|
| `ref/actions_flash/RE_NOTES.md` | **ATJ2127 (MIPS)** + Beken BK3266 Bluetooth. The yqhx/syscall concepts are useful; the registers, MIPS16 ABI and Bluetooth findings are not ATJ2157 facts. |
| `ref/actions_fwsc/docs_technical-notes.md` | A different ATJ2157 board with **4 MiB SPI NOR** and a hardware scrambler. Its write-protection section is NOR `SR1`/`SR2` BP/CMP, not our parallel NAND. Its boot/ROM notes are still useful cross-checks. |
| `ref/actions_fwsc/docs_FLASH-INSTALL.md` | AGPTEK A02 board procedure. The production sequence (scan → chip record → driver → write) is the part that transfers; pin config and driver choice are board-specific. |
| `ref/actions_flash/payload/README.md` | ATJ2127 MIPS payloads; use `payload_arm/` for this chip. |

## 9. Habits that caught real mistakes

1. **Poison every buffer before judging a read.**
2. **Calibrate every status byte against a known-good operation.**
3. **A control that cannot fail proves nothing** (rewriting identical data, waiting on an
   already-clear bit, reading back into the write buffer).
4. **One ADFU session per chain.**
5. When a document contradicts itself, the later numbered section wins.

## 10. Custom code and the grid UI (found the hard way)

| Attempt | Result |
|---|---|
| Put the navigation stub in the zero padding after `MAINMENU.AP`'s code (runtime `0x110450`) | **Crashes on any directional key.** The stub is outside the code segment declared in the yqhx header (file `0x4800..0x4c48` = runtime `0x110000..0x110448`), so it is never mapped. There is no zero run of 16 bytes or more inside the segment. Any new code has to live inside the declared segment or in a new app. |
| Early return from the nav handler (set index, return) | Crashes on any directional key (`cfw_diag.bin`). Skipping the stock next routine's bookkeeping is one cause. |
| Preset index, then run the stock next routine (`cfw_diag2.bin`) | Crashes on any directional key. Still uses the out-of-segment stub, so it is the same bug. |
| Pure pass-through stub (`cfw_iso.bin`) | Crashes on every directional key. Confirms the stub location is the cause, not the logic. |
| Reading Ghidra's `FUN_00119d94` as a function in `DRV_LCD.DRV` | **Wrong.** It is the packed `svc #N` table. Don't trace calls into it as code. |
| Using ATJ2259 LCD register map (`LCD_BASE 0xB00F8000`, `ref/actions-hacking/lcd`) for ATJ2157 | **Not applicable.** Different chip, MIPS. Only the ATJ2157 controller block at `0xc01a0000` is a candidate, not confirmed. |
| Treating the frame word `0x9600` (240 × 160) as the panel size | **Unconfirmed.** It is half of a 240 × 320 canvas that most UI resources use. Don't size a framebuffer or font layout from it until a datasheet or a known-good draw confirms it. |
| Assuming the LCD clock bit in `0xc0001008` from one module | **Unresolved.** `KER_INIT.BIN` and `KERNEL.DRV` set `0x1000000`, `KERNEL.DRV` also sets `0x8000`. No writer is tied to the LCD directly. |
| Scanning for `movs #0x11` / `#0x29` near a `bl` to find the panel init | **Too noisy.** Over 40 modules match. Only `DRV_LCD.DRV` file `0x1d18` is a real panel sequence, found by reading the thunks it calls. |
| Reading `DRV_LCD.DRV` code only from the declared segment | **Misses the panel sequence.** The power on/off function at file `0x1d18` is outside the declared code segment. Check the file size against the yqhx segments before assuming the extracted code is complete. |
| Hello test (Tools menu) as an LCD probe: buffer read back as `0x00001295`, not the magic | Not yet explained. The probe may not have run, or the buffer address is wrong or overwritten. `probe_pat` is the test that separates these. |
| `adfu read_mem 0xc0001000` to read clock/LCD registers | **Doesn't work.** Peripheral addresses alias SRAM (code-like bytes returned). Use an on-device app to read peripherals. |
| Pattern probe (`probe_pat`) as a readback test: magic and `0x41500000+i` not in SRAM after the Hello test | **Failed.** The app's entry did not write its buffer, so the probe can't tell us anything about peripherals yet. Also: `read_mem 0x200014` and `0x14` return the same bytes (SRAM alias). |
| Running the Hello app from Tools: the device drops off USB after the app exits | Happens each time. Plan replug after every run. |
| Loop-on-entry test (`probe_loop`) from the Tools "Hello test" | **Entry never called.** The device paused, then returned to the menu. The problem is the launch path, not the probe contents. |
| Assuming `MANAGER.AP`'s declared code contains the app-launch dispatch | **Wrong.** The declared code is only the AP entry prologue. The name table at file `0x4824` and the dispatch code are outside the declared segments. Same mistake as `DRV_LCD.DRV`. |
| Assuming HELLO's app id 13 is reached through MANAGER.AP's visible code | **Not found there.** Searching MANAGER.AP's declared code and literals for the run request (`0x0201`) finds nothing. The dispatcher is elsewhere (kernel or undeclared region), and it is still unidentified. |
| Dumping device RAM via ADFU (`read_mem`) while a custom app runs, to find the kernel's SVC dispatcher | **Shows only the last-loaded module.** Modules share the `0x110000` base and overwrite each other; KERNEL code at `0x119f80` was zero in the dump. A stock-running dump needs another capture route. |
| Reading LCD/clock registers from the ADFU handler state and treating them as the running configuration | Not valid. The `read_mem2` values come from the ADFU/boot state (see 20). Repeat after the stock firmware boots. |
