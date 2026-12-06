#!/usr/bin/env python3
"""Build a *canary* LFI image: the stock firmware with only one visible change.

The only edit is adding menu id 9 (TOOLS) to MAINMENU_AP_ID_ARRAY, in both
CONFIG.TXT and CONFIG.BIN. No modules are added or removed and the image size is
unchanged, so the result can be flashed safely and the change is visible: the
player menu gains a Tools entry.

    python3 src/build_tools_fw.py [--src work/lfi_repaired.bin] [--out work/tools_fw.bin]

Reuses the layout/checksum helpers from build_hello_fw.py so the directory
checksum, head checksum and every per-file checksum are recomputed. Verify with:

    ref/actions_flash/fwhelper/fwhelper work/tools_fw.bin scan_lfi
    python3 src/lfi_diff.py --only-changed work/lfi_repaired.bin work/tools_fw.bin
"""

import argparse
import struct
import sys

sys.path.insert(0, "src")
import build_hello_fw as B   # noqa: E402  (local helper module)


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--src", default="work/lfi_repaired.bin")
    ap.add_argument("--out", default="work/tools_fw.bin")
    args = ap.parse_args()

    image = open(args.src, "rb").read()
    if len(image) < B.DIR_END or struct.unpack_from("<I", image, 0)[0] != B.LFI_MAGIC:
        raise SystemExit("not an LFI image")

    entries = B.read_dir(image)
    print(f"input: {len(image)} bytes, {len(entries)} entries")

    def find(name, magic=None):
        hits = [e for e in entries if e["name"].split()[0] == name]
        if magic:
            hits = [h for h in hits if h["data"][:len(magic)] == magic]
        if len(hits) != 1:
            raise SystemExit(f"expected one {name}, found {len(hits)}")
        return hits[0]

    # Only change: enable TOOLS (id 9). Deliberately NOT id 12, because this
    # image contains no HELLO.AP and referencing a missing app would be wrong.
    B.NEW_IDS = [0, 7, 11, 8, 4, 10, 9]

    cfg_bin = find("CONFIG", b"cfg")
    cfg_bin["data"] = B.patch_config_bin(cfg_bin["data"])
    cfg_txt = find("CONFIG", b"//")
    cfg_txt["data"] = B.patch_config_txt(cfg_txt["data"])

    # Lay the data out page-aligned in directory order (same as build_hello_fw).
    pos = B.DIR_END
    for e in entries:
        e["off"] = pos
        pos += e["len"]
    out = bytearray(pos)
    out[:4] = struct.pack("<I", B.LFI_MAGIC)
    out[4:B.DIR_OFF] = image[4:B.DIR_OFF]
    for i, e in enumerate(entries):
        slot = B.DIR_OFF + i * 0x20
        out[slot:slot + 11] = B.pack_name(e["name"])
        out[slot + 11:slot + 16] = b"\x00" * 5
        struct.pack_into("<II", out, slot + 0x10, e["off"] // B.PAGE, e["len"])
        struct.pack_into("<II", out, slot + 0x18, e["flags"],
                         B.checksum32(e["data"]))
        out[e["off"]:e["off"] + e["len"]] = e["data"]

    struct.pack_into("<I", out, 0x10, B.checksum32(out[B.DIR_OFF:B.DIR_END]))
    struct.pack_into("<H", out, B.HEAD_CHK_OFF,
                     B.checksum16(out[:B.HEAD_CHK_OFF]))

    open(args.out, "wb").write(bytes(out))
    print(f"wrote {args.out}: {len(out)} bytes, {len(entries)} entries")
    print(f"dir checksum {struct.unpack_from('<I', out, 0x10)[0]:#010x} "
          f"head checksum {struct.unpack_from('<H', out, B.HEAD_CHK_OFF)[0]:#06x}")


if __name__ == "__main__":
    main()
