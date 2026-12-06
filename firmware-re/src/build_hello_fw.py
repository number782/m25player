#!/usr/bin/env python3
"""
Build a patched ATJ2157 firmware image that adds a "HELLO WORLD" menu entry.

    python3 src/build_hello_fw.py [--in work/lfi_repaired.bin]
                                  [--out work/hello_fw.bin]
                                  [--app build/hello.elf]

What it changes:

  1. Adds a new 512-byte yqhx application, HELLO.AP, to the LFI directory.
     Its code is the entry stub compiled from src/hello.s.
  2. Points MANAGER.AP's application table slot 12 (the unused "user1.ap"
     slot) at "hello.ap".
  3. Adds ids 9 (tools) and 12 to MAINMENU_AP_ID_ARRAY in CONFIG.TXT and in the
     binary, so the device gains Tools -> Firmware upgrade as well as the new
     menu entry
     config table CONFIG.BIN.
  4. Frees the 512 bytes by shortening KERNEL.DRV, whose last 512 bytes are
     zero padding past the end of every segment its header declares.

The image size, the LFI head checksum, the directory checksum and every
per-file checksum are recomputed, exactly as ref/actions_flash/fwhelper
does when it reads an image.

For the current combined CFW (Tools menu + Hello-in-Tools + RECORD "No" fix)
use `src/build_cfw.py`, which imports the helpers below and rebinds NEW_IDS.
"""

import argparse
import os
import struct
import subprocess
import sys

LFI_MAGIC = 0x0FF0AA55
DIR_OFF = 0x200
DIR_END = 0x2000
HEAD_CHK_OFF = 0x1FE
PAGE = 512

# The firmware version string lives ONLY in the LFI header at offset 4
# (stock: "1.101.56", 8 bytes + NUL padding to offset 0x10).  The
# Settings -> Version Information screen shows it from the header BREC
# loads at 0x108000.  Our replacement must stay <= 8 chars.
VER_OFF = 4
VER_LEN = 8
VER_FILE = os.path.join(os.path.dirname(__file__), "..", "work", "cfw_version.txt")


def current_version():
    try:
        v = open(VER_FILE).read().strip()
        if v:
            return v
    except OSError:
        pass
    return "CFW V0.1"


def bump_version(v):
    """CFW V0.9 -> CFW V1.0, CFW V0.1 -> CFW V0.2. Keeps <= 8 chars."""
    prefix, _, num = v.rpartition("V")
    major, _, minor = num.partition(".")
    minor = int(minor) + 1
    if minor > 9:
        major, minor = str(int(major) + 1), 0
    return "%sV%s.%d" % (prefix, major, minor)

NAME_RE = set("abcdefghijklmnopqrstuvwxyz0123456789_")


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


def pack_name(name):
    """FAT-style 'BASE   EXT ' field, 11 bytes, space padded."""
    base, _, ext = name.partition(".")
    field = (base.upper().ljust(8, " ") + ext.upper().ljust(3, " "))[:11]
    return field.encode("ascii")


def read_dir(image):
    entries = []
    for i in range(DIR_OFF, DIR_END, 0x20):
        if not image[i]:
            break
        name = image[i:i + 11].decode("ascii")
        off_pages, length, flags, chk = struct.unpack("<IIII", image[i + 0x10:i + 0x20])
        entries.append({
            "slot": i,
            "name": name,
            "off": off_pages * PAGE,
            "len": length,
            "flags": flags,
            "chk": chk,
            "data": image[off_pages * PAGE:off_pages * PAGE + length],
        })
    return entries


def elf_section(path, name):
    import tempfile
    with tempfile.NamedTemporaryFile(suffix=".bin", delete=False) as f:
        out = f.name
    subprocess.run(
        ["arm-none-eabi-objcopy", "-O", "binary", "-j", name, path, out],
        check=True)
    data = open(out, "rb").read()
    os.unlink(out)
    return data


def build_app(elf_path):
    code = elf_section(elf_path, ".text")
    data = elf_section(elf_path, ".data")
    code_base = 0x110000
    data_base = 0x200000

    code_off = 0x40
    data_off = 0x100
    if code_off + len(code) > data_off:
        raise SystemExit("app code too large for the layout")
    if data_off + len(data) > PAGE:
        raise SystemExit("app data too large for the layout")

    hdr = bytearray(PAGE)
    struct.pack_into("<I", hdr, 0x00, 0x40150)          # type, same as every other AP
    hdr[4:8] = b"yqhx"
    struct.pack_into("<II", hdr, 0x08, code_off, len(code))
    struct.pack_into("<I", hdr, 0x10, code_base)
    struct.pack_into("<II", hdr, 0x14, data_off, len(data))
    struct.pack_into("<I", hdr, 0x1c, data_base)
    struct.pack_into("<II", hdr, 0x20, 0, 0)            # bss
    struct.pack_into("<I", hdr, 0x28, code_base | 1)    # init = entry, Thumb bit set
    struct.pack_into("<I", hdr, 0x2c, 0)                # exit
    struct.pack_into("<II", hdr, 0x30, 0, 0)            # extra
    struct.pack_into("<I", hdr, 0x3c, 0)                # export

    blob = bytearray(hdr)
    blob[code_off:code_off + len(code)] = code
    blob[data_off:data_off + len(data)] = data
    return bytes(blob)


def patch_manager(blob, slot=b"user1.ap"):
    old = slot
    new = b"hello.ap"
    n = blob.count(old)
    if n != 1:
        raise SystemExit(f"expected exactly one {old!r} in MANAGER.AP, found {n}")
    return blob.replace(old, new)


SETTING_VER_OLD = b"20260601"          # SETTING.AP build-date string shown as
                                       # the software version; exactly 8 chars


def patch_setting_version(blob, version):
    """Settings -> Version Information shows 'M25_V2.0' and the build date
    '20260601' from SETTING.AP data.  Replace the date with our version
    string (must be exactly 8 chars to keep the length).  The LFI header
    version stays stock on purpose: BREC validates the image and must not
    see a foreign header."""
    new = version.encode("ascii")
    if len(new) != len(SETTING_VER_OLD):
        raise SystemExit("version %r must be exactly 8 chars" % version)
    n = blob.count(SETTING_VER_OLD)
    if n != 1:
        raise SystemExit(f"expected exactly one {SETTING_VER_OLD!r} in "
                         f"SETTING.AP, found {n}")
    return blob.replace(SETTING_VER_OLD, new)


# Menu ids written into MAINMENU_AP_ID_ARRAY.  The stock build ships
# [0, 7, 11, 8, 4, 10] = music, record, bt, radio, ebook, setting.
#   + 9   enables TOOLS, which is where "Firmware upgrade" lives.  Without it
#         the vendor SD-card updater is unreachable on this build.
#   + 12  is our HELLO app, which takes over MANAGER.AP's unused user1 slot.
# Experiment v0.3: tools FIRST.  The label the first item gets tells us how
# labels are resolved:  "Tools"  -> labels are per-app-id;
#                       "Music"  -> labels are per-menu-position.
NEW_IDS = [9, 7, 11, 8, 4, 10]


def patch_config_txt(blob):
    """Rewrite the active MAINMENU_AP_ID_ARRAY line.

    CONFIG.TXT is GB18030 and the line is followed by a Chinese comment, so the
    replacement must *shift* the remainder rather than overwrite it in place --
    overwriting silently eats the `//` that starts the comment.

    The new id list comes from NEW_IDS, so callers that only want a subset (e.g.
    tools without the new app) can rebind NEW_IDS first.
    """
    old = b"MAINMENU_AP_ID_ARRAY = 0[0,7,11,8,4,10];"
    new = (b"MAINMENU_AP_ID_ARRAY = 0[" +
           b",".join(str(i).encode() for i in NEW_IDS) + b"];")
    if blob.count(old) != 1:
        raise SystemExit("could not find MAINMENU_AP_ID_ARRAY in CONFIG.TXT")

    i = blob.find(old)
    delta = len(new) - len(old)
    if delta > 0 and any(blob[len(blob) - delta:]):
        raise SystemExit("CONFIG.TXT trailing padding is not zero")

    out = bytearray(blob)
    tail_start = i + len(old)
    tail_end = len(blob) - max(delta, 0)
    tail = blob[tail_start:tail_end]
    out[i:i + len(new)] = new
    out[i + len(new):i + len(new) + len(tail)] = tail
    if delta < 0:
        out[len(blob) + delta:] = b"\x00" * -delta
    return bytes(out)


def patch_config_bin(blob):
    """CONFIG.BIN is a table of (u32 offset, u32 length) pairs starting at 0x10
    followed by the values themselves.  Entry 1 is MAINMENU_AP_ID_ARRAY:
    u16 id, u16 count, count * u16 values."""
    out = bytearray(blob)
    entry = 0x18
    off, length = struct.unpack("<II", blob[entry:entry + 8])
    if off != 0x4D4 or length != 16:
        raise SystemExit("unexpected MAINMENU_AP_ID_ARRAY entry in CONFIG.BIN")

    values = list(struct.unpack("<8H", blob[off:off + 16]))
    if values[:2] != [0, 6] or values[2:] != [0, 7, 11, 8, 4, 10]:
        raise SystemExit("unexpected MAINMENU_AP_ID_ARRAY contents: %r" % values)

    new_values = [values[0], len(NEW_IDS)] + NEW_IDS
    new_len = len(new_values) * 2
    delta = new_len - length

    # Move the following values to fit the replacement array while keeping
    # CONFIG.BIN's size unchanged. The directory of (offset, length) pairs
    # occupies 0x10..0x4c0; every value block after this array moves by delta,
    # so its directory offset must move too. Leaving those offsets untouched
    # makes Settings and menu consumers read bytes from the middle of the
    # preceding value, which can produce duplicate/wrong menu items.
    if delta > 0 and any(blob[len(blob) - delta:]):
        raise SystemExit("CONFIG.BIN trailing padding is not zero")
    tail = blob[off + length:len(blob) - max(delta, 0)]
    if off + new_len + len(tail) > len(blob):
        raise SystemExit("CONFIG.BIN has no room for the extra ids")

    out[off:off + new_len] = struct.pack("<%dH" % len(new_values), *new_values)
    out[off + new_len:off + new_len + len(tail)] = tail
    table_end = struct.unpack_from("<I", blob, 0x10)[0]
    if table_end < 0x10 or (table_end - 0x10) % 8:
        raise SystemExit("unexpected CONFIG.BIN offset table boundary")
    for entry_off in range(0x10, table_end, 8):
        value_off, value_len = struct.unpack_from("<II", out, entry_off)
        if entry_off != entry and value_off >= off + length:
            struct.pack_into("<I", out, entry_off, value_off + delta)
    if delta < 0:
        out[len(blob) + delta:] = b"\x00" * -delta
    struct.pack_into("<I", out, entry + 4, new_len)

    return bytes(out)


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--src", default="work/lfi_repaired.bin")
    ap.add_argument("--out", default="work/hello_fw.bin")
    ap.add_argument("--app", default="build/hello.elf")
    ap.add_argument("--version", default=None,
                    help="version string for the LFI header / Settings screen "
                         "(max 8 chars; default: read work/cfw_version.txt, "
                         "else CFW V0.1)")
    ap.add_argument("--bump", action="store_true",
                    help="increment the stored version first (CFW V0.1 -> V0.2)")
    args = ap.parse_args()

    version = args.version or current_version()
    if args.bump:
        version = bump_version(version)
    if len(version.encode("ascii")) > VER_LEN:
        raise SystemExit("version %r longer than %d chars" % (version, VER_LEN))
    with open(VER_FILE, "w") as f:
        f.write(version + "\n")
    print("version: %s" % version)

    image = open(args.src, "rb").read()
    if len(image) < DIR_END or int.from_bytes(image[:4], "little") != LFI_MAGIC:
        raise SystemExit("not an LFI image")

    entries = read_dir(image)
    total_data = sum(e["len"] for e in entries)
    print(f"input: {len(image)} bytes, {len(entries)} entries, "
          f"{total_data} bytes of data")

    def find(name, magic=None):
        # exact match on the 11-byte FAT-style field modulo space padding
        # ("KERNEL DRV" matches the raw "KERNEL  DRV"; prefix matching would
        # also hit SETTING.INI/MCG/STY)
        key = name.replace(" ", "")
        hits = [e for e in entries if e["name"].replace(" ", "") == key]
        if magic:
            hits = [e for e in hits if e["data"][:len(magic)] == magic]
        if len(hits) != 1:
            raise SystemExit(f"expected one {name!r}, found {len(hits)}")
        return hits[0]

    # 1. free 512 bytes of padding
    kern = find("KERNEL DRV")
    if kern["len"] < PAGE or kern["data"][-PAGE:] != b"\x00" * PAGE:
        raise SystemExit("KERNEL.DRV does not end in 512 zero bytes")
    kern["len"] -= PAGE
    kern["data"] = kern["data"][:-PAGE]

    # 2. the new application
    app = build_app(args.app)
    entries.append({
        "slot": 0,
        "name": "HELLO   AP ",
        "off": 0,
        "len": len(app),
        "flags": 0,
        "chk": 0,
        "data": app,
    })

    # 3. menu wiring
    find("MANAGER AP")["data"] = patch_manager(find("MANAGER AP")["data"])
    find("CONFIG BIN", b"cfg")["data"] = patch_config_bin(
        find("CONFIG BIN", b"cfg")["data"])
    cfg_txt = find("CONFIG TXT", b"//")
    cfg_txt["data"] = patch_config_txt(cfg_txt["data"])
    find("SETTING AP")["data"] = patch_setting_version(
        find("SETTING AP")["data"], version)

    # 4. lay the data out, page aligned, in directory order
    pos = DIR_END
    for e in entries:
        e["off"] = pos
        pos += e["len"]
    image_size = pos

    out = bytearray(image_size)
    out[:4] = struct.pack("<I", LFI_MAGIC)
    out[4:DIR_OFF] = image[4:DIR_OFF]
    # NOTE: the LFI header version string is left STOCK on purpose.  The
    # Settings version screen reads SETTING.AP (patched above), and BREC
    # validates the image against the stock header.
    for i, e in enumerate(entries):
        slot = DIR_OFF + i * 0x20
        out[slot:slot + 11] = pack_name(e["name"])
        out[slot + 11:slot + 16] = b"\x00" * 5
        struct.pack_into("<II", out, slot + 0x10, e["off"] // PAGE, e["len"])
        struct.pack_into("<II", out, slot + 0x18, e["flags"], checksum32(e["data"]))
        out[e["off"]:e["off"] + e["len"]] = e["data"]
    out[DIR_OFF:DIR_END] = bytes(out[DIR_OFF:DIR_END])
    struct.pack_into("<I", out, 0x10, checksum32(bytes(out[DIR_OFF:DIR_END])))
    struct.pack_into("<H", out, HEAD_CHK_OFF, checksum16(bytes(out[:HEAD_CHK_OFF])))

    open(args.out, "wb").write(out)
    print(f"wrote {args.out}: {image_size} bytes, {len(entries)} entries, "
          f"version {version!r}")

    # self-check
    chk = checksum32(bytes(out[DIR_OFF:DIR_END]))
    head = checksum16(bytes(out[:HEAD_CHK_OFF]))
    ok = all(
        checksum32(out[e["off"]:e["off"] + e["len"]]) ==
        int.from_bytes(out[DIR_OFF + i * 0x20 + 0x1c:DIR_OFF + i * 0x20 + 0x20], "little")
        for i, e in enumerate(entries))
    print(f"dir checksum 0x{chk:08x} head checksum 0x{head:04x} "
          f"per-file checksums {'OK' if ok else 'FAILED'}")


if __name__ == "__main__":
    main()
