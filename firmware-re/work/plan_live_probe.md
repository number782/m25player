# Plan: get our code running on the device and read its state back

Status: DRAFT. Nothing here is flashed. Each flash needs an explicit "flash X".

## Goal
Run our own code inside the stock running system, record state (LCD/clock registers, RAM), and read it back over ADFU without a display. Later goal: replace stock apps.

## Known facts this plan relies on
- Stock main-menu PLAY enters menus (verified on device). So the menu launch path works for stock app ids.
- The Tools "Hello test" path (app id 13) never calls our entry (loop test). So HELLO is not a valid test vehicle.
- ADFU reads (`read_mem2` via adfus at 0x118000) can read any address, but only after a reset into ADFU, which ends the running session.
- SRAM is kept across normal and watchdog resets (per the YP3 port notes; unverified on our unit).
- Modules share runtime base 0x110000, so an overwritten module replaces the stock one at that address.

## Step 1: confirm our entry runs inside a stock app (one flash)
- Pick a stock app that PLAY launches from the main menu. Candidate: Setting (id 10, menu index 5). Record (id 7) is the alternative.
- Build a probe with `b .` as the first instruction of `entry` (same as `src/probe_loop.s`) and overwrite that app's body in the image.
- Result A: device freezes on PLAY → our entry runs. Go to Step 2.
- Result B: returns to menu → the launch path does not call that module's entry either. Stop and rethink.
- Restore stock after the test (`work/lfi_repaired.bin`, one flash).

## Step 2: write state to RAM and read it back (one flash)
- Probe writes a magic word and the Step 3 register snapshot to a fixed RAM buffer, then returns normally to the menu.
- After the return, switch to ADFU and read the buffer with `actions_dump ... read_mem2 <addr> <size>` (one call).
- Read-only peripheral access only. No writes to 0xc0000000-0xc0200000 peripherals.
- Pass criteria: magic found, values differ from the ADFU-state snapshot (`0xc01c0000` words 1..13 = 1 in ADFU; the LCD blocks are zero in ADFU).

## Step 3: register snapshot targets (read-only)
- `0xc0001000` (CMU), `0xc01a0000` (LCD controller hypothesis), `0xc01c0000` (power/mode), `0xc0070000`, `0xc0070200` (frame size), `0xc0071000` (timing), `0xc0030000` (PMU/RTC, watchdog kick at `0xc003001c`).
- Size: 5 blocks x 10 words = 200 bytes plus 4-byte magic. Fits the existing `probe_lcd.s` layout.

## Step 4: watchdog recovery (only after Steps 1-2 work)
- Before adding any risky write, find the watchdog configuration in KER_INIT/KERNEL (writes near `0xc0030000`). Do not arm it from guesses.
- Goal: a hang returns to ADFU by itself, so no replug is needed.

## Step 5: optional, later
- Clock-gate bit for LCD (`0xc0001008` bit 0x1000000 vs 0x8000) by toggling in the probe and comparing LCD register reads. Only with Step 4 in place.

## Risks
- A hang needs a replug or power cycle. The probe must not write to peripherals before the clock/gate is known.
- Overwriting a stock app removes it until the stock image is restored.
- Each flash is a full 11-block write (~10 min per run).

## Decisions needed from you
1. Which stock app to overwrite for Step 1: Setting (recommended, PLAY-launched from the menu) or Record.
2. Approval to proceed with Step 1 (flash on "flash X").

## Documentation
- Findings from each step go into `NEW_DOCUMENTATION/60-firmware-internals.md` and `90-pitfalls-and-blind-alleys.md`. This plan is kept in `work/`.
