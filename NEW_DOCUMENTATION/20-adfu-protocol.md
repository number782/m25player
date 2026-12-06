# 20 — ADFU protocol and host tooling

## Tools

| Tool | Purpose |
|---|---|
| `firmware-re/src/adfu` | Our passive client: `status`, `wait`, `inquiry`, `info`, `reset`/`reboot`, `msd`, `read_mem`, `scsi`, plus `lfi` |
| `firmware-re/ref/actions_flash/actions_dump` | Reference client; also drives payloads: `simple_switch`, `write_mem`, `exec_ret`, `read_mem2`, `read_brec`, `find_lfi`, `read_lfi`, `write_flash`, `reset` |
| `firmware-re/ref/actions_flash/fwhelper` | LFI tool: `lfi_repair`, `scan_lfi`, `unpack_lfi`, `scan_file` |

## Request / response framing

ADFU is USB bulk-only transport with vendor SCSI CDBs wrapped in USBC/USBS.

USBC request, 31 bytes:

```
0..3   'USBC'
4..7   tag        LE
8..11  data_len   LE
12     flags      (bit7 = expect data back)
13     lun
14     cdb_len
15..30 cdb[16]
```

USBS status, 13 bytes: `'USBS'`, tag LE (must equal the request tag), residue LE, status byte.
`status=0` = accepted, `status=2` = parsed but rejected.

Framing is mandatory: a bare 36-byte SCSI CDB without USBC framing is rejected with
`status=2`.

## CDB surface

| `cdb[0]` | Meaning |
|---|---|
| `0x12` | SCSI INQUIRY (`cdb_len=6`, BE16 reply length at `cdb[3..4]`) — **rejected by the Boot ROM** (`status=2`); implemented by the firmware's USB drivers, not the ROM |
| `0xcc` | ADFU info (`cdb_len=16`, `cdb[7]` = reply length 0x12). Reply: `\0CADFUD` + chip id (`0x3051` = ATJ2157) + `0x41` |
| `0xcc`, `cdb[7]=11` | Reset step 1, expects ASCII `ACTIONSUSBD` (implemented by normal firmware `UDISK.AP`) |
| `0xcb`, `cdb[1]=0x21`, `cdb[7]=2` | Reset step 2, expects `ff 00` (normal firmware) |
| `0xcd` | ADFU op wrapper: cmd LE at `cdb[1..4]`, len LE at `cdb[5..8]`, addr LE at `cdb[9..12]` |
| `0x10` | Flash access through the loaded vendor flash driver (`write_flash`/`read_lfi`) |
| `0xb0` | Vendor reset in normal firmware (`UDISK.AP`); rejected by the ADFU ROM |

`0xcd` sub-commands:

| Sub | Meaning |
|---|---|
| `0x13` | WRITERAM |
| `0x93` | READRAM |
| `0x20` | SWITCH (start `adfus` at an address) |
| `0x21` | EXEC |
| `0x22` | RETSIZE |
| `0x23` | READRET |

## Mode switching

**Mass storage → ADFU: works.** `./adfu reset` sends `0xcc` len 11 then `0xcb 0x21`, waits for
re-enumeration and retries up to 3× (25 s each). `reboot` is an alias. No replug or power-button
hold is needed.

**ADFU → mass storage: impossible via CDBs on this ROM.** Measured from ADFU mode:
`0xcb 0x21` times out; `0xcc` len 11 returns the longer `CADFUD` info reply; `0xb0` is rejected
(`status=2`). Power-cycle with the power button only to get the FAT volumes back.

In mass-storage mode the kernel owns interface 0, so raw bulk writes fail with EIO until the
kernel driver is detached:

1. find the bulk endpoint pair (`bmAttributes == 2`),
2. `libusb_kernel_driver_active` → `libusb_detach_kernel_driver` (the FAT volume disappears),
3. `libusb_claim_interface`.

## Payload mechanism

The Boot ROM only implements `0xcc`/`0xcb`/`0xcd`. Extended reads and writes need payloads:

| Address | Payload |
|---|---|
| `0x118000` | `adfus.bin` — replacement ADFU handler; enables RAM ops and `exec` |
| `0x11e000` | second-stage payload (`nandread`, `nandhwsc`, `nandwrite`, flash driver) |
| `0x11a000` | NAND DMA destination window (see 40 for the rule) |
| `0x11ffe0` | `nandwrite` control block |
| `0x124008` | `nandwrite` result block |
| `0x120000`/`0x120010`/`0x120100` | args / result pointer / 16 KiB data buffer used by the reference payloads |
| `0x125400` | chip-record slot expected by the vendor flash driver |

Typical single invocation:

```sh
cd firmware-re/ref/actions_flash
./actions_dump chip 2157 \
  simple_switch 0x118000 ../../build/adfus.bin \
  write_mem 0x11e000 0 0 ../../build/nandread.bin \
  exec_ret 0x11e000 -1
```

**The whole chain must run in one `actions_dump` invocation.** The device reboots out of an
ADFU session when it ends, and commands issued while it is not yet in ADFU appear to hang.
`src/nand_do.sh` automates "get into ADFU → verify it answers → run the chain".

## READRAM is address-masked

`READRAM` (`0xcd` + `0x93`) returns the same 256 KiB physical SRAM window for `0x0`, `0x80000`
and `0x100000` (verified by comparing dumps: only 3 live bytes differ). Consequences:

- Boot ROM and NAND are **not** reachable through the stock handler; use the `adfus` stub.
- Reads that matter must go through `read_mem2` (stub), not `./adfu read_mem`.
- Speed: 512-byte round trips ≈ 0.4 ms; 1 MiB in ≈ 0.39 s.

## Identified live

`./adfu info` returns `00 43 41 44 46 55 44 30 51 41 …` = `\0CADFUD` + `0x3051` + `0x41`,
USBS status 0. `./adfu inquiry` (CDB `0x12`) returns `status=2`: expected, because INQUIRY is
implemented in the firmware's USB driver, not the Boot ROM.

## Normal-mode SCSI surface

In normal firmware the device personality is `UDISK.AP` (the USB host role is `UHOST.DRV`).
Its SCSI dispatcher handles standard storage commands (`0x00`, `0x03`, `0x12`, `0x1a/0x5a`,
`0x1b`, `0x1e`, `0x23`, `0x25`, `0x28/0xce`, `0x2a`, `0x2f`, `0x43`, `0x45`, `0x51`, `0x55`) and
vendor commands `0xb0` (reset), `0xbd` (fixed string), `0xca`, `0xcb`, `0xcc` (`ACTIONSUSBD`),
`0xdd` (fixed DMA). `0xcd` is not implemented there. No normal-mode opcode returns arbitrary
memory.

## Peripheral reads via read_mem2 (first working result)

Single invocation per block, on a device in ADFU mode (10d6:10d6), stock firmware flashed:

```sh
cd firmware-re/ref/actions_flash
./actions_dump chip 2157 simple_switch 0x118000 ../../build/adfus.bin \
    read_mem2 0xc0001000 0x40 /tmp/clk.bin
```

Results (first 0x40 bytes of each block, read back non-zero or distinct from SRAM code):
- `0xc0001000` (CMU): `02 00 00 00 00 00 00 00 03 00 00 00 00 00 00 00 11 00 00 00 ...` then zeros.
- `0xc01a0000` (LCD controller block, hypothesis): all zero.
- `0xc01c0000` (pad/power block): word 0 is `0`, words 1..13 are `1`, rest zero.
- `0xc0070000` (display/frame engine, hypothesis): all zero.

Caveat: these reads happen while the device is in the ADFU handler (adfus loaded), not while the
stock firmware runs. The values are the state left by the ADFU/boot ROM, so they are not evidence
of the running LCD configuration. Repeat the reads after booting stock firmware before using them
for the LCD clock/enable question. The reads did not hang the device.

### Second snapshot (ADFU/boot state, same method)

One `actions_dump chip 2157 simple_switch 0x118000 build/adfus.bin read_mem2 <addr> 0x40` per address,
device in ADFU with stock `lfi_repaired.bin` flashed. Results:
- `0xc0070200` (frame size reg candidate): all zero.
- `0xc0071000` (timing table candidate): all zero.
- `0xc01c0200`: all zero.
- `0xc0001000` (CMU): word0 `0x02`, word2 `0x03`, word4 `0x11`, rest zero. Same as the earlier snapshot.

Caveat: these are the state after reset into ADFU, not the running firmware's LCD state.
