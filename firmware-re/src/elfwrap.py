#!/usr/bin/env python3
"""Wrap raw firmware segments into a minimal 32-bit ARM ELF so Ghidra's loader
places them at their *runtime* addresses.

Why: Ghidra's raw-binary importer needs an explicit base address, and the
pi-ghidra headless wrapper does not expose one. Padding a segment out to
0xbfc36000 with zeros would create a 3.2 GiB memory block. A hand-built ELF
with one PT_LOAD per segment gives Ghidra the real addresses, real permissions,
and an entry point (the yqhx `export` value, thumb bit included).

Usage:
    elfwrap.py out.elf --entry 0xbfc36c1c \
        seg 0xbfc36000 work/uhost/code.bin rx \
        seg 0x9fc24400 work/uhost/data.bin rw
"""
import argparse
import struct
import sys

EHDR = 52
PHDR = 32   # Elf32_Phdr is 8 words: type, offset, vaddr, paddr, filesz, memsz, flags, align

def build(segments, entry):
    n = len(segments)
    body_off = EHDR + n * PHDR
    # align first segment body to 16 bytes
    body_off = (body_off + 15) & ~15

    offs = []
    cur = body_off
    for seg in segments:
        offs.append(cur)
        cur += len(seg[1])
        cur = (cur + 15) & ~15

    flags = 0
    # EF_ARM_EXECOSDS not needed; keep 0. Ghidra reads e_flags for endian/ABI.
    ident = b"\x7fELF" + bytes([1, 1, 1, 0, 0]) + b"\x00" * 7   # 4 + 5 + 7 = 16
    hdr = ident + struct.pack(
        "<HHIIIIIHHHHHH",
        2,          # ET_EXEC
        40,         # EM_ARM (40); 8 is EM_MIPS
        1,          # e_version
        entry,
        EHDR,       # e_phoff
        0,          # e_shoff
        flags,
        EHDR,
        PHDR,
        n,
        0,
        0,
        0,
    )

    ph = b""
    for (vaddr, data, perm), off in zip(segments, offs):
        pflags = 1 if "x" in perm else 0
        if "r" in perm:
            pflags |= 4
        if "w" in perm:
            pflags |= 2
        # p_type, p_offset, p_vaddr, p_paddr, p_filesz, p_memsz, p_flags, p_align
        ph += struct.pack("<IIIIIIII", 1, off, vaddr, vaddr, len(data), len(data), pflags, 0x1000)

    out = bytearray(hdr + ph)
    out.extend(b"\x00" * (body_off - len(out)))
    for (vaddr, data, perm), off in zip(segments, offs):
        out[off:off + len(data)] = data
    return bytes(out)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("out")
    ap.add_argument("--entry", required=True)
    ap.add_argument("rest", nargs="+", help="seg <vaddr> <file> <perm>")
    a = ap.parse_args()

    segs = []
    it = a.rest
    i = 0
    while i < len(it):
        if it[i] != "seg":
            sys.exit("expected 'seg'")
        vaddr = int(it[i + 1], 0)
        with open(it[i + 2], "rb") as f:
            data = f.read()
        perm = it[i + 3] if i + 3 < len(it) else "rx"
        segs.append((vaddr, data, perm))
        i += 4

    with open(a.out, "wb") as f:
        f.write(build(segs, int(a.entry, 0)))
    print("wrote %s entry=0x%x segments=%d" % (a.out, int(a.entry, 0), len(segs)))


if __name__ == "__main__":
    main()
