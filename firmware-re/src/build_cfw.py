#!/usr/bin/env python3
"""
Build the combined CFW image:

  1. The stock Music app (id 0) stays in the first menu slot, and Tools
     (id 9) uses its own final slot. HELLO uses user2 (id 13) under Tools.
  2. A new "Hello" leaf is appended to the Tools menu tree
     (TOOLS.MCG), using a new label in TOOLS.STY and a 48-byte launcher stub
     added to TOOLS.AP.  The stub posts the same "run app id" request the main
     menu uses, then returns 0x8015 so the Tools app exits and the system
     starts the requested app. HELLO is app id 13, which is MANAGER.AP's
     unused user2 slot, repointed at hello.ap.
  3. RECORD "No" -> main menu: the "Save recording?" dialog's No branch returns
     0x8014 (stay) at runtime 0x1102f6.  It is changed to 0x8015 (exit), the
     code both MAINMENU.AP and RECORD.AP return for the 0x102 back event.
  4. RECORD.AP's boot event (0xB1) auto-starts recording. Make that event
     return through the app's existing 0x8015 exit path so the launcher shows.
  5. Disable MAINMENU.AP's startup auto-run event (0xB1).

The image keeps the stock total size: KERNEL.DRV ends in 512 bytes of zero
padding after its last declared segment, so those bytes are dropped and the
512-byte HELLO.AP is placed in the hole.  Every later file keeps its stock
offset, so only the pages of the files we actually patch differ from stock.
The LFI head checksum, directory checksum and every per-file checksum are
recomputed.

    python3 src/build_cfw.py [--src work/lfi_repaired.bin]
                             [--out work/cfw.bin]
                             [--app build/hello.elf]
                             [--version "CFW V1.0"]

Verify with:

    ref/actions_flash/fwhelper/fwhelper work/cfw.bin scan_lfi
    python3 src/lfi_diff.py --only-changed work/lfi_repaired.bin work/cfw.bin
"""

import argparse
import os
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import build_hello_fw as B   # noqa: E402  (shared layout/checksum helpers)

# ---- RECORD.AP No-branch -------------------------------------------------
# RECORD.AP code starts at file 0x2800 / runtime 0x110000.  The instruction
# "movw r0, #0x8014" lives at runtime 0x1102f6 (file 0x2af6):
#   48 f2 14 00      movw r0, #0x8014
# The low immediate byte is at file 0x2af8: 0x14 -> 0x15 gives #0x8015.
RECORD_MOVW_OFF = 0x2AF6
RECORD_MOVW_OLD = bytes.fromhex("48f21400")

# RECORD.AP's B1 startup event is what sends a cold boot directly into
# Recording. Return through the existing 0x8015 exit path at 0x11013a for
# this event. The earlier conditional patch inverted only one condition and
# let the other path fall through into the auto-record body.
RECORD_BOOT_BRANCH_OFF = 0x2940
RECORD_BOOT_BRANCH_OLD = bytes.fromhex("1548")  # ldr r0, [pc, #0x54]
RECORD_BOOT_BRANCH_NEW = bytes.fromhex("fbe7")  # b 0x11013a

# MAINMENU.AP's event 0xB1 handler tests the auto-run flag at runtime 0x11002e.
# Its conditional BNE at 0x110030 skips the launch path only when the saved
# flag is zero. Replace it with an unconditional branch to the same safe return
# at 0x110080. Code starts at file offset 0x4800 in MAINMENU.AP.
MAINMENU_AUTORUN_BRANCH_OFF = 0x4830
MAINMENU_AUTORUN_BRANCH_OLD = bytes.fromhex("26d1")  # bne 0x110080
MAINMENU_AUTORUN_BRANCH_NEW = bytes.fromhex("26e0")  # b   0x110080


def patch_record_no_exit(blob):
    if blob[RECORD_MOVW_OFF:RECORD_MOVW_OFF + 4] != RECORD_MOVW_OLD:
        raise SystemExit("RECORD.AP: unexpected bytes at 0x%x: %s"
                         % (RECORD_MOVW_OFF,
                            blob[RECORD_MOVW_OFF:RECORD_MOVW_OFF + 4].hex(" ")))
    out = bytearray(blob)
    out[RECORD_MOVW_OFF + 2] = 0x15
    return bytes(out)


def patch_record_boot_to_menu(blob):
    off = RECORD_BOOT_BRANCH_OFF
    old = blob[off:off + 2]
    if old != RECORD_BOOT_BRANCH_OLD:
        raise SystemExit("RECORD.AP: unexpected boot-event branch at 0x%x: %s"
                         % (off, old.hex(" ")))
    out = bytearray(blob)
    out[off:off + 2] = RECORD_BOOT_BRANCH_NEW
    return bytes(out)


def patch_mainmenu_disable_autorun(blob):
    off = MAINMENU_AUTORUN_BRANCH_OFF
    old = blob[off:off + 2]
    if old != MAINMENU_AUTORUN_BRANCH_OLD:
        raise SystemExit("MAINMENU.AP: unexpected auto-run branch at file "
                         "0x%x: %s" % (off, old.hex(" ")))
    out = bytearray(blob)
    out[off:off + 2] = MAINMENU_AUTORUN_BRANCH_NEW
    return bytes(out)


# ---- TOOLS.AP launcher stub ----------------------------------------------
# Overlay 0x18041000 (file 0x4000, declared size 0x36c) holds the Tools menu
# item handlers.  We append this stub at 0x1804136c and bump the overlay size
# to 0x3a0; the surrounding file padding is zero and the next overlay starts
# at file 0x4400, so nothing is overwritten.
#
#   push {r4, lr}
#   sub  sp, #8
#   movw r0, #0x0201        ; "run app" request
#   str  r0, [sp]
#   movs r0, #0
#   str  r0, [sp, #4]       ; clear app-id/mode words
#   movs r0, #13            ; app id 13 (HELLO.AP via MANAGER user2 slot)
#   strb r0, [sp, #4]
#   movs r0, #1             ; mode 1, as used by MAINMENU's launcher
#   strb r0, [sp, #5]
#   movs r3, #0             ; clear unused launch-service arguments
#   mov  r2, r3
#   mov  r1, sp
#   movs r0, #0xf           ; svc-f service slot
#   movw ip, #0x0189
#   movt ip, #0x0011        ; -> 0x110189, TOOLS.AP's own svc-f entry
#   blx  ip
#   movw r0, #0x8015        ; exit to the shell; it starts the queued app
#   add  sp, #8
#   pop  {r4, pc}
TOOLS_HANDLER_RUNTIME = 0x1804136C
TOOLS_HANDLER = bytes.fromhex(
    "10b582b0" "40f20120" "0090" "0020" "0190"
    "0d20" "8df80400" "0120" "8df80500"
    "0023" "1a46" "6946" "0f20" "40f2891c" "c0f2110c" "e047"
    "48f21500" "02b0" "10bd")
TOOLS_HANDLER_SVCF_CALL = bytes.fromhex("40f2891cc0f2110ce047")
TOOLS_SVCF_RUNTIME = 0x110188
TOOLS_BLOCK_FILE = 0x4000
TOOLS_BLOCK_BASE = 0x18041000
TOOLS_BLOCK_OLD_SIZE = 0x36C
TOOLS_BLOCK_NEW_SIZE = 0x3A0

# ---- TOOLS.MCG menu tree --------------------------------------------------
# Header: "test", then u16 node_header_off=0x10, u16 node_count=0x15.
# Node header, 12 bytes: u16 id, u16 child_count, u32 child_off, u32 parent.
# Child record, 20 bytes: u16 target (0x7fff = leaf), u16 label_sty_index,
#                         u32 ?, u32 handler|1, u32 ?, u32 ?.
# Root nodes 0xba and 0xbb each represent a Tools menu context and have six
# children. Extend both roots so Hello appears whichever context the firmware
# selects. Child arrays are contiguous in node order; inserting one record at
# each root's end preserves that layout. The data region ends at 0x6d4 before
# the inserts and 0x6fc after; the file stays 2048 bytes.
MCG_NODE_OFF = 0x10
MCG_ROOT_ID = 0x00BA
MCG_ROOT_IDS = (0x00BA, 0x00BB)
MCG_ROOT_COUNT = 6
MCG_OLD_CHILDREN = 0x10C
MCG_SECOND_ROOT_CHILDREN = 0x184
MCG_HELLO_LABEL = 187

# ---- TOOLS.STY label ------------------------------------------------------
# The string table starts at 0x34054 with 197 (offset, byte-length) pairs.
# Index 187 is a long generic help string not used by the Tools UI; replace it
# with "Hello\0" and shorten its length.  UTF-16LE, NUL included.
STY_TABLE_OFF = 0x34054
STY_HELLO_INDEX = MCG_HELLO_LABEL
STY_HELLO_TEXT = "Hello test".encode("utf-16le") + b"\x00\x00"


def patch_tools_ap(blob):
    out = bytearray(blob)
    rec = struct.pack("<III", TOOLS_BLOCK_FILE, TOOLS_BLOCK_BASE,
                      TOOLS_BLOCK_OLD_SIZE)
    n = blob.count(rec)
    if n != 1:
        raise SystemExit("TOOLS.AP: expected one overlay record for "
                         "0x%08x, found %d" % (TOOLS_BLOCK_BASE, n))
    off = blob.find(rec)
    struct.pack_into("<I", out, off + 8, TOOLS_BLOCK_NEW_SIZE)

    code_off = TOOLS_BLOCK_FILE + (TOOLS_HANDLER_RUNTIME - TOOLS_BLOCK_BASE)
    if code_off + len(TOOLS_HANDLER) > TOOLS_BLOCK_FILE + TOOLS_BLOCK_NEW_SIZE:
        raise SystemExit("TOOLS.AP: launcher does not fit in the overlay")
    if any(out[code_off:code_off + len(TOOLS_HANDLER)]):
        raise SystemExit("TOOLS.AP: launcher target is not zero padding")
    out[code_off:code_off + len(TOOLS_HANDLER)] = TOOLS_HANDLER
    return bytes(out)


def patch_tools_mcg(blob):
    out = bytearray(blob)
    hdr_off, n_nodes = struct.unpack_from("<HH", out, 0x0C)
    nodes = []
    for n in range(n_nodes):
        off = hdr_off + n * 12
        nid, ncount, nchild, nparent = struct.unpack_from("<HHII", out, off)
        nodes.append((off, nid, ncount, nchild))
        if ncount and (nchild + ncount * 20 > len(out)):
            raise SystemExit("TOOLS.MCG: node %#x runs past the file" % nid)
    hello = struct.pack("<HHIIII", 0x7FFF, MCG_HELLO_LABEL, 0,
                        TOOLS_HANDLER_RUNTIME | 1, 0, 0)

    # Confirm the two expected roots and contiguous child arrays before any
    # edit. This also protects against inserting into an unknown MCG variant.
    by_id = {nid: (off, count, child) for off, nid, count, child in nodes}
    if set(MCG_ROOT_IDS) - set(by_id):
        raise SystemExit("TOOLS.MCG: missing one of the expected root nodes")
    if by_id[MCG_ROOT_ID][1:] != (MCG_ROOT_COUNT, MCG_OLD_CHILDREN):
        raise SystemExit("TOOLS.MCG: unexpected first root %r" %
                         (by_id[MCG_ROOT_ID],))
    if by_id[MCG_ROOT_IDS[1]][1:] != (MCG_ROOT_COUNT,
                                      MCG_SECOND_ROOT_CHILDREN):
        raise SystemExit("TOOLS.MCG: unexpected second root %r" %
                         (by_id[MCG_ROOT_IDS[1]],))
    for i, (off, nid, count, child) in enumerate(nodes):
        if count and i and child != nodes[i - 1][3] + nodes[i - 1][2] * 20:
            raise SystemExit("TOOLS.MCG: node %#x arrays are not contiguous" % nid)
    end = max(child + count * 20 for _, _, count, child in nodes)
    if end + 40 > len(out) or any(out[end:end + 40]):
        raise SystemExit("TOOLS.MCG: no room for both Hello entries")

    # Insert in reverse root order so earlier arrays retain their offsets.
    for root_id in reversed(MCG_ROOT_IDS):
        off, count, child = by_id[root_id]
        insert_at = child + count * 20
        out[insert_at:insert_at] = hello
        struct.pack_into("<H", out, off + 2, count + 1)
        for n in range(n_nodes):
            node_off = hdr_off + n * 12
            _, node_count, node_child, _ = struct.unpack_from(
                "<HHII", out, node_off)
            if node_child >= insert_at:
                struct.pack_into("<I", out, node_off + 4, node_child + 20)
        # Refresh current offsets/counts after this insertion for the next root.
        by_id = {}
        for node_off, node_id, _, _ in nodes:
            ncount, nchild = struct.unpack_from("<HI", out, node_off + 2)
            by_id[node_id] = (node_off, ncount, nchild)
    del out[len(blob):]
    return bytes(out)


def patch_tools_sty(blob):
    out = bytearray(blob)
    entry = STY_TABLE_OFF + STY_HELLO_INDEX * 8
    text_off, text_len = struct.unpack_from("<II", out, entry)
    if not (text_off + text_len <= len(out) and text_len >= len(STY_HELLO_TEXT)):
        raise SystemExit("TOOLS.STY: unexpected string %d (off %#x len %#x)"
                         % (STY_HELLO_INDEX, text_off, text_len))
    out[text_off:text_off + len(STY_HELLO_TEXT)] = STY_HELLO_TEXT
    struct.pack_into("<I", out, entry + 4, len(STY_HELLO_TEXT))
    return bytes(out)


def patch_autorun_off(blob):
    """Make auto-run disabled and reject a previously saved enabled value."""
    old = b"SETTING_AP_ID_AUTORUN_SET = 0[0,1];"
    new = b"SETTING_AP_ID_AUTORUN_SET = 0[0,0];"
    if blob.count(old) != 1:
        raise SystemExit("CONFIG.TXT: expected one AUTORUN setting")
    return blob.replace(old, new)


def patch_autorun_schema_off(blob):
    """Make the Settings schema reject an old saved Auto run value of 1."""
    key = b"key=SETTING_AP_ID_AUTORUN_SET;"
    start = blob.find(key)
    if start < 0 or blob.find(key, start + 1) >= 0:
        raise SystemExit("CONFIG.SPC: expected one AUTORUN setting section")
    end = blob.find(b"\n\n", start)
    if end < 0:
        raise SystemExit("CONFIG.SPC: AUTORUN section is unterminated")
    section = blob[start:end]
    old = b"RANGE=0,1;"
    if section.count(old) != 1:
        raise SystemExit("CONFIG.SPC: unexpected AUTORUN range")
    return blob[:start] + section.replace(old, b"RANGE=0,0;") + blob[end:]


def verify(path, version, src_path):
    """Re-read the written image and assert every intended edit survived."""
    image = open(path, "rb").read()
    entries = B.read_dir(image)
    stock = B.read_dir(open(src_path, "rb").read())

    # The firmware's LFI loader expects one physical file range per entry.
    # A shared-offset HELLO.STY experiment passed checksums but caused the
    # player to stay in ADFU after reboot, so reject aliases/overlaps here.
    previous_end = B.DIR_END
    seen_offsets = set()
    for entry in entries:
        if entry["off"] in seen_offsets or entry["off"] < previous_end:
            raise SystemExit("verify: duplicate or overlapping LFI storage at %s"
                             % entry["name"])
        seen_offsets.add(entry["off"])
        previous_end = entry["off"] + entry["len"]

    def one(name, magic=None):
        key = name.replace(" ", "")
        hits = [e for e in entries if e["name"].replace(" ", "") == key]
        if magic:
            hits = [h for h in hits if h["data"][:len(magic)] == magic]
        if len(hits) != 1:
            raise SystemExit("verify: expected one %r, found %d"
                             % (name, len(hits)))
        return hits[0]

    hello = one("HELLO AP")
    if hello["len"] != B.PAGE or hello["data"][4:8] != b"yqhx":
        raise SystemExit("verify: HELLO.AP is malformed")
    # The yqhx header stores BSS size/base at 0x20/0x24 and init at 0x28.
    # Catch a malformed header that would leave the app entry point NULL.
    hello_entry = struct.unpack_from("<I", hello["data"], 0x28)[0]
    if hello_entry != 0x110001:
        raise SystemExit("verify: HELLO.AP init entry is %#x, expected 0x110001"
                         % hello_entry)
    alarm = one("ALARM AP")["data"]
    hello_data_off, hello_data_len = struct.unpack_from("<II", hello["data"], 0x14)
    alarm_data_off, alarm_data_len = struct.unpack_from("<II", alarm, 0x14)
    if hello_data_len < 0x20 or alarm_data_len < 0x20 or \
            hello["data"][hello_data_off:hello_data_off + 0x20] != \
            alarm[alarm_data_off:alarm_data_off + 0x20]:
        raise SystemExit("verify: HELLO.AP shared UI context differs from stock")

    # HELLO must sit in the page KERNEL gave up, and no other file may move.
    idx = next(i for i, e in enumerate(entries)
               if e["name"].replace(" ", "") == "HELLOAP")
    kern = entries[idx - 1]
    if kern["name"].replace(" ", "") != "KERNELDRV" or hello["off"] != \
            kern["off"] + kern["len"]:
        raise SystemExit("verify: HELLO.AP does not fill the KERNEL hole")
    if idx + 1 < len(entries) and \
            hello["off"] + hello["len"] != entries[idx + 1]["off"]:
        raise SystemExit("verify: gap after HELLO.AP")
    stock_off = {e["name"]: e["off"] for e in stock}
    for e in entries:
        key = e["name"].replace(" ", "")
        if key in ("KERNELDRV", "HELLOAP"):
            continue
        if stock_off.get(e["name"]) != e["off"]:
            raise SystemExit("verify: %r moved from %#x to %#x"
                             % (e["name"], stock_off.get(e["name"], -1),
                                e["off"]))

    if one("RECORD AP")["data"][RECORD_MOVW_OFF:
                                  RECORD_MOVW_OFF + 4] != bytes.fromhex("48f21500"):
        raise SystemExit("verify: RECORD.AP No-branch is not patched")
    if one("RECORD AP")["data"][RECORD_BOOT_BRANCH_OFF:
                                  RECORD_BOOT_BRANCH_OFF + 2] != RECORD_BOOT_BRANCH_NEW:
        raise SystemExit("verify: RECORD.AP B1 startup event does not return to menu")

    mainmenu = one("MAINMENU AP")["data"]
    if mainmenu[MAINMENU_AUTORUN_BRANCH_OFF:
                MAINMENU_AUTORUN_BRANCH_OFF + 2] != MAINMENU_AUTORUN_BRANCH_NEW:
        raise SystemExit("verify: MAINMENU.AP startup auto-run is not disabled")

    tools = one("TOOLS AP")["data"]
    rec_off = tools.find(struct.pack("<II", TOOLS_BLOCK_FILE, TOOLS_BLOCK_BASE))
    if rec_off < 0 or struct.unpack_from("<I", tools, rec_off + 8)[0] != \
            TOOLS_BLOCK_NEW_SIZE:
        raise SystemExit("verify: TOOLS.AP overlay size not updated")
    code_off = TOOLS_BLOCK_FILE + (TOOLS_HANDLER_RUNTIME - TOOLS_BLOCK_BASE)
    if tools[code_off:code_off + len(TOOLS_HANDLER)] != TOOLS_HANDLER:
        raise SystemExit("verify: TOOLS.AP launcher bytes differ")
    if TOOLS_HANDLER.count(TOOLS_HANDLER_SVCF_CALL) != 1:
        raise SystemExit("verify: TOOLS.AP launcher does not call its own svc-f entry")
    tools_code = one("TOOLS AP")["data"][0x2800:0x2800 + 0x34c]
    if tools_code[TOOLS_SVCF_RUNTIME - 0x110000:][:2] != bytes.fromhex("0fdf"):
        raise SystemExit("verify: TOOLS.AP svc-f entry is not svc #0xf")

    mcg = one("TOOLS MCG")["data"]
    hdr_off, n_nodes = struct.unpack_from("<HH", mcg, 0x0C)
    roots = {}
    for n in range(n_nodes):
        off = hdr_off + n * 12
        nid, count, child_off, _ = struct.unpack_from("<HHII", mcg, off)
        if nid in MCG_ROOT_IDS:
            roots[nid] = (count, child_off)
            target, label, _, handler, _, _ = struct.unpack_from(
                "<HHIIII", mcg, child_off + MCG_ROOT_COUNT * 20)
            if (count != MCG_ROOT_COUNT + 1 or
                    (target, label, handler) != (0x7FFF, MCG_HELLO_LABEL,
                                                  TOOLS_HANDLER_RUNTIME | 1)):
                raise SystemExit("verify: TOOLS.MCG Hello item is wrong "
                                 "for root %#x" % nid)
    if set(roots) != set(MCG_ROOT_IDS):
        raise SystemExit("verify: TOOLS.MCG Hello is missing from a root")
    prev_end = None
    for n in range(n_nodes):
        _, ncount, nchild, _ = struct.unpack_from("<HHII", mcg, hdr_off + n * 12)
        if prev_end is not None and nchild != prev_end:
            raise SystemExit("verify: TOOLS.MCG arrays are not contiguous")
        prev_end = nchild + ncount * 20
    if prev_end != 0x6FC:
        raise SystemExit("verify: TOOLS.MCG data ends at %#x" % prev_end)

    sty = one("TOOLS STY")["data"]
    entry = STY_TABLE_OFF + STY_HELLO_INDEX * 8
    text_off, text_len = struct.unpack_from("<II", sty, entry)
    if sty[text_off:text_off + text_len] != STY_HELLO_TEXT:
        raise SystemExit("verify: TOOLS.STY Hello label is wrong")

    mgr = one("MANAGER AP")["data"]
    if (mgr.count(b"hello.ap") != 1 or mgr.count(b"user1.ap") != 1 or
            mgr.count(b"user2.ap") != 0 or mgr.count(b"user3.ap") != 1):
        raise SystemExit("verify: MANAGER.AP user2 slot not repointed to HELLO")

    cfg = one("CONFIG BIN", b"cfg")["data"]
    off, length = struct.unpack_from("<II", cfg, 0x18)
    values = struct.unpack_from("<%dH" % (length // 2), cfg, off)
    if list(values) != [0, len(B.NEW_IDS)] + B.NEW_IDS:
        raise SystemExit("verify: CONFIG.BIN menu array %r" % (values,))
    stock_cfg = next(e["data"] for e in stock
                     if e["name"].replace(" ", "") == "CONFIGBIN")
    table_end = struct.unpack_from("<I", stock_cfg, 0x10)[0]
    delta = length - 16
    for entry_off in range(0x10, table_end, 8):
        old_off, old_len = struct.unpack_from("<II", stock_cfg, entry_off)
        new_off, new_len = struct.unpack_from("<II", cfg, entry_off)
        moved = entry_off != 0x18 and old_off >= 0x4E4
        expected = old_off + (delta if moved else 0)
        expected_len = length if entry_off == 0x18 else old_len
        if (new_off, new_len) != (expected, expected_len):
            raise SystemExit("verify: CONFIG.BIN offset entry %#x is %r, "
                             "expected (%#x, %#x)" %
                             (entry_off, (new_off, new_len), expected,
                              expected_len))
    if B.NEW_IDS != [0, 7, 11, 8, 4, 10, 9]:
        raise SystemExit("verify: stock Music (id 0) must be first and Tools (id 9) must have its own final slot")

    cfg_txt = one("CONFIG TXT", b"//")["data"]
    if cfg_txt.count(b"SETTING_AP_ID_AUTORUN_SET = 0[0,0];") != 1:
        raise SystemExit("verify: auto-run is not forced off")
    cfg_spc = one("CONFIG SPC")["data"]
    autorun_start = cfg_spc.find(b"key=SETTING_AP_ID_AUTORUN_SET;")
    autorun_end = cfg_spc.find(b"\n\n", autorun_start)
    if (autorun_start < 0 or autorun_end < 0 or
            b"RANGE=0,0;" not in cfg_spc[autorun_start:autorun_end]):
        raise SystemExit("verify: CONFIG.SPC still permits auto-run")
    active = (b"MAINMENU_AP_ID_ARRAY = 0[" +
              b",".join(str(i).encode() for i in B.NEW_IDS) + b"];")
    if cfg_txt.count(active) != 1 or cfg_txt.count(b"MAINMENU_AP_ID_ARRAY") != 3:
        raise SystemExit("verify: CONFIG.TXT active menu line is wrong")

    if one("SETTING AP")["data"].count(version.encode()) != 1:
        raise SystemExit("verify: SETTING.AP version missing")
    print("verify: OK")


def main():
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--src", default="work/lfi_repaired.bin")
    ap.add_argument("--out", default="work/cfw.bin")
    ap.add_argument("--app", default="build/hello.elf")
    ap.add_argument("--version", default=None,
                    help="Settings version string, exactly 8 chars "
                         "(default: read work/cfw_version.txt, else CFW V0.1)")
    args = ap.parse_args()

    version = args.version or B.current_version()
    if len(version.encode("ascii")) != len(B.SETTING_VER_OLD):
        raise SystemExit("version %r must be exactly %d chars"
                         % (version, len(B.SETTING_VER_OLD)))

    image = open(args.src, "rb").read()
    if len(image) < B.DIR_END or struct.unpack_from("<I", image, 0)[0] != B.LFI_MAGIC:
        raise SystemExit("not an LFI image")

    entries = B.read_dir(image)
    print("input: %d bytes, %d entries" % (len(image), len(entries)))

    def find(name, magic=None):
        key = name.replace(" ", "")
        hits = [e for e in entries if e["name"].replace(" ", "") == key]
        if magic:
            hits = [e for e in hits if e["data"][:len(magic)] == magic]
        if len(hits) != 1:
            raise SystemExit("expected one %r, found %d" % (name, len(hits)))
        return hits[0]

    # 1. free 512 bytes of dead padding and put HELLO.AP in that hole: KERNEL
    #    shrinks by one page and HELLO occupies it, so every later entry keeps
    #    its stock offset and the image stays byte-identical outside the files
    #    we actually patch.
    kern = find("KERNEL DRV")
    if kern["len"] < B.PAGE or kern["data"][-B.PAGE:] != b"\x00" * B.PAGE:
        raise SystemExit("KERNEL.DRV does not end in 512 zero bytes")
    kern["len"] -= B.PAGE
    kern["data"] = kern["data"][:-B.PAGE]

    app = B.build_app(args.app)
    entries.insert(entries.index(kern) + 1, {
        "slot": 0,
        "name": "HELLO   AP ",
        "off": 0,
        "len": len(app),
        "flags": 0,
        "chk": 0,
        "data": app,
    })

    # 2. Keep the stock Music app (id 0) first and put Tools (id 9) in its
    # own final slot. IDs 12 and 13 are user1/user2, not Music.
    B.NEW_IDS = [0, 7, 11, 8, 4, 10, 9]
    cfg_bin = find("CONFIG BIN", b"cfg")
    cfg_bin["data"] = B.patch_config_bin(cfg_bin["data"])
    cfg_txt = find("CONFIG TXT", b"//")
    cfg_txt["data"] = patch_autorun_off(B.patch_config_txt(cfg_txt["data"]))
    cfg_spc = find("CONFIG SPC")
    cfg_spc["data"] = patch_autorun_schema_off(cfg_spc["data"])

    # 3. HELLO takes over MANAGER's unused user2 slot (id 13), leaving the
    # separate user1 slot (id 12) unused.
    mgr = find("MANAGER AP")
    mgr["data"] = B.patch_manager(mgr["data"], slot=b"user2.ap")

    # 4. Tools menu: launcher stub + extra menu item + label
    tools_ap = find("TOOLS AP")
    tools_ap["data"] = patch_tools_ap(tools_ap["data"])
    tools_mcg = find("TOOLS MCG")
    tools_mcg["data"] = patch_tools_mcg(tools_mcg["data"])
    tools_sty = find("TOOLS STY")
    tools_sty["data"] = patch_tools_sty(tools_sty["data"])

    # 5. Do not let the main menu's startup event launch a saved auto-run app.
    mainmenu = find("MAINMENU AP")
    mainmenu["data"] = patch_mainmenu_disable_autorun(mainmenu["data"])

    # 6. RECORD "No" leaves instead of going back to the record screen
    rec = find("RECORD AP")
    rec["data"] = patch_record_no_exit(rec["data"])
    rec["data"] = patch_record_boot_to_menu(rec["data"])

    # 7. Settings version screen
    setting = find("SETTING AP")
    setting["data"] = B.patch_setting_version(setting["data"], version)

    # 7. lay the data out page-aligned in directory order
    pos = B.DIR_END
    for e in entries:
        e["off"] = pos
        pos += e["len"]
    image_size = pos
    if image_size != len(image):
        raise SystemExit("image size changed %d -> %d (BREC expects the stock "
                         "size)" % (len(image), image_size))

    out = bytearray(image_size)
    out[:4] = struct.pack("<I", B.LFI_MAGIC)
    out[4:B.DIR_OFF] = image[4:B.DIR_OFF]     # stock header version on purpose
    for i, e in enumerate(entries):
        slot = B.DIR_OFF + i * 0x20
        out[slot:slot + 11] = B.pack_name(e["name"])
        out[slot + 11:slot + 16] = b"\x00" * 5
        struct.pack_into("<II", out, slot + 0x10, e["off"] // B.PAGE, e["len"])
        struct.pack_into("<II", out, slot + 0x18, e["flags"],
                         B.checksum32(e["data"]))
        out[e["off"]:e["off"] + e["len"]] = e["data"]

    struct.pack_into("<I", out, 0x10,
                     B.checksum32(bytes(out[B.DIR_OFF:B.DIR_END])))
    struct.pack_into("<H", out, B.HEAD_CHK_OFF,
                     B.checksum16(bytes(out[:B.HEAD_CHK_OFF])))

    open(args.out, "wb").write(bytes(out))
    print("wrote %s: %d bytes, %d entries, version %r"
          % (args.out, image_size, len(entries), version))

    ok = all(
        B.checksum32(out[e["off"]:e["off"] + e["len"]]) ==
        int.from_bytes(out[B.DIR_OFF + i * 0x20 + 0x1c:
                           B.DIR_OFF + i * 0x20 + 0x20], "little")
        for i, e in enumerate(entries))
    print("head checksum 0x%04x, dir checksum 0x%08x, per-file checksums %s"
          % (B.checksum16(bytes(out[:B.HEAD_CHK_OFF])),
             B.checksum32(bytes(out[B.DIR_OFF:B.DIR_END])),
             "OK" if ok else "FAILED"))
    if not ok:
        raise SystemExit("per-file checksum verification failed")
    verify(args.out, version, args.src)


if __name__ == "__main__":
    main()
