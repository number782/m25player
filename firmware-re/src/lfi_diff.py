#!/usr/bin/env python3
"""
Compare two LFI firmware images entry by entry.

    python3 src/lfi_diff.py work/lfi_repaired.bin work/hello_fw.bin

Prints one line per directory slot that differs, with the number of differing
bytes in the entry's data, plus the head/directory checksums of both images.

The directory's offset field is a *page number*, not a byte offset: the real
offset is page * 512.  Getting this wrong makes every entry look different.
"""

import argparse
import struct
import sys

DIR_OFF = 0x200
DIR_END = 0x2000
HEAD_CHK_OFF = 0x1FE
PAGE = 512


def checksum16(data):
    s = 0
    for i in range(0, len(data) & ~1, 2):
        s += int.from_bytes(data[i:i + 2], "little")
    return s & 0xFFFF


def checksum32(data):
    s = 0
    for i in range(0, len(data) & ~3, 4):
        s += int.from_bytes(data[i:i + 4], "little")
    return s & 0xFFFFFFFF


def read_dir(image):
    entries = []
    for i in range(DIR_OFF, DIR_END, 0x20):
        if not image[i]:
            break
        name = image[i:i + 11].decode("ascii", "replace")
        page, length, flags, chk = struct.unpack_from("<IIII", image, i + 0x10)
        off = page * PAGE
        entries.append({
            "slot": i,
            "name": name,
            "key": name.rstrip(),
            "off": off,
            "len": length,
            "flags": flags,
            "chk": chk,
        })
    return entries


def head_ok(image):
    stored = int.from_bytes(image[HEAD_CHK_OFF:HEAD_CHK_OFF + 2], "little")
    return stored, checksum16(image[:HEAD_CHK_OFF])


def dir_ok(image):
    stored = int.from_bytes(image[0x10:0x14], "little")
    return stored, checksum32(image[DIR_OFF:DIR_END])


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("a")
    ap.add_argument("b")
    ap.add_argument("--bytes", action="store_true",
                    help="show the first differing bytes as hex")
    ap.add_argument("--only-changed", action="store_true",
                    help="skip entries whose data is identical (only moved)")
    args = ap.parse_args()

    ia = open(args.a, "rb").read()
    ib = open(args.b, "rb").read()

    for label, img in (("A", ia), ("B", ib)):
        h_stored, h_calc = head_ok(img)
        d_stored, d_calc = dir_ok(img)
        print(f"{label}: {len(img)} bytes  "
              f"head chk 0x{h_stored:04x} (calc 0x{h_calc:04x})  "
              f"dir chk 0x{d_stored:08x} (calc 0x{d_calc:08x})")

    ea = read_dir(ia)
    eb = read_dir(ib)
    print(f"entries: {len(ea)} -> {len(eb)}")

    # Two entries can share a short name (CONFIG.BIN and CONFIG.TXT both read
    # as "CONFIG"), so key on the full padded name instead.
    by_key_a = {e["key"]: e for e in ea}
    by_key_b = {e["key"]: e for e in eb}

    removed = sorted(set(by_key_a) - set(by_key_b))
    added = sorted(set(by_key_b) - set(by_key_a))
    if removed:
        print("removed entries: " + ", ".join(removed))
    if added:
        print("added entries: " + ", ".join(added))

    total_diff = 0
    changed = 0
    for key in sorted(set(by_key_a) & set(by_key_b)):
        a, b = by_key_a[key], by_key_b[key]
        da = ia[a["off"]:a["off"] + a["len"]]
        db = ib[b["off"]:b["off"] + b["len"]]
        if a["off"] == b["off"] and a["len"] == b["len"] and da == db:
            continue
        n = sum(1 for x, y in zip(da, db) if x != y)
        total_diff += n
        changed += 1
        if n == 0 and args.only_changed:
            continue
        print(f"{key:<12} dir@{a['slot']:04x} "
              f"off {a['off']:08x}->{b['off']:08x} "
              f"len {a['len']:08x}->{b['len']:08x} "
              f"{n} bytes differ")
        if args.bytes and n:
            for i, (x, y) in enumerate(zip(da, db)):
                if x != y:
                    print(f"    +{i:06x}: {x:02x} -> {y:02x}")

    print(f"{changed} entries changed, {total_diff} differing bytes")
    return 0 if total_diff == 0 else 1


if __name__ == "__main__":
    sys.exit(main())
