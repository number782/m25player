#!/usr/bin/env python3
"""yqhx (Actions firmware container) header parser / segment extractor.

Header layout (little-endian), magic 'yqhx' at offset 4:

  0x00  u32  type/flags        (0x00040244 style; low byte = group)
  0x04  char[4] 'yqhx'
  0x08  u32  code_file_off
  0x0c  u32  code_size
  0x10  u32  code_runtime_base
  0x14  u32  data_file_off
  0x18  u32  data_size
  0x1c  u32  data_runtime_base
  0x20  u32  bss_size
  0x24  u32  bss_runtime_base
  0x28  u32  init
  0x2c  u32  exit
  0x30  u32  extra_file_off
  0x34  u32  extra_size          (no runtime base in the header)
  0x38  u32  (unused / zero in every image checked)
  0x3c  u32  export              (runtime entry point, bit0 = thumb)

Subcommands
  info  FILE                 print the header
    dump  FILE SEG [OUT]     write one segment (code|data|extra|raw)
  find  FILE PATTERN       byte-search, print offsets and surrounding bytes
  elf   FILE OUT.elf       wrap code+data into an ELF so Ghidra loads it at the
                           real runtime addresses
"""
import sys

EHDR, PHDR = 52, 32   # Elf32_Phdr is 8 words: type, offset, vaddr, paddr,
                      # filesz, memsz, flags, align (as GNU ld emits it)


def header(d):
    if d[4:8] != b"yqhx":
        return None
    g = lambda i: int.from_bytes(d[i:i + 4], "little")
    return {
        "type": g(0), "code": (g(8), g(12), g(16)),
        "data": (g(20), g(24), g(28)), "bss": (g(32), g(36)),
        "init": g(40), "exit": g(44),
        "extra": (g(48), g(52)), "export": g(60),
    }


def seg_bytes(d, h, name):
    if name == "raw":
        return d
    if name in ("code", "data"):
        off, size, base = h[name]
        return d[off:off + size], base
    if name == "extra":
        off, size = h["extra"]
        return d[off:off + size], None
    if name == "bss":
        return b"", h["bss"][1]
    raise SystemExit("unknown segment " + name)


def elf_wrap(segs, entry, out):
    n = len(segs)
    body = (EHDR + n * PHDR + 15) & ~15
    offs, cur = [], body
    for _, data in segs:
        offs.append(cur)
        cur = (cur + len(data) + 15) & ~15
    import struct
    hdr = (b"\x7fELF" + bytes([1, 1, 1, 0, 0]) + b"\x00" * 7) + \
        struct.pack("<HHIIIIIHHHHHH", 2, 40, 1, entry, EHDR, 0, 0,
                    EHDR, PHDR, n, 0, 0, 0)          # e_machine 40 = EM_ARM
    ph = b""
    for (vaddr, data), off in zip(segs, offs):
        ph += struct.pack("<IIIIIIII", 1, off, vaddr, vaddr, len(data), len(data), 5, 0x1000)
    buf = bytearray(hdr + ph)
    buf.extend(b"\x00" * (body - len(buf)))
    for (vaddr, data), off in zip(segs, offs):
        buf[off:off + len(data)] = data
    open(out, "wb").write(bytes(buf))


def main():
    if len(sys.argv) < 3:
        print(__doc__)
        return 1
    cmd, path = sys.argv[1], sys.argv[2]
    d = open(path, "rb").read()
    h = header(d)
    if h is None:
        print("%s: not a yqhx container (%d bytes, magic %s)" % (path, len(d), d[4:8]))
        return 1

    if cmd == "info":
        print("%s  size=%d  type=0x%x" % (path, len(d), h["type"]))
        print("  code  file 0x%08x..0x%08x  runtime 0x%08x" %
              (h["code"][0], h["code"][0] + h["code"][1], h["code"][2]))
        print("  data  file 0x%08x..0x%08x  runtime 0x%08x" %
              (h["data"][0], h["data"][0] + h["data"][1], h["data"][2]))
        print("  bss   size 0x%08x  runtime 0x%08x" % h["bss"])
        print("  init=0x%08x exit=0x%08x export=0x%08x" % (h["init"], h["exit"], h["export"]))
        print("  extra file 0x%08x size 0x%08x (no runtime base in header)" % h["extra"])
        return 0

    if cmd == "dump":
        name = sys.argv[3]
        out = sys.argv[4] if len(sys.argv) > 4 else None
        data, base = seg_bytes(d, h, name)
        if out:
            open(out, "wb").write(data)
            print("wrote %s (%d bytes)%s" % (out, len(data),
                                             "" if base is None else " runtime base 0x%08x" % base))
        else:
            sys.stdout.buffer.write(data)
        return 0

    if cmd == "find":
        pat = sys.argv[3].encode("utf-8", "surrogateescape")
        n = 0
        i = d.find(pat)
        while i >= 0:
            print("0x%08x  %s" % (i, d[max(0, i - 16):i + len(pat) + 16].hex()))
            print("           %r" % d[i:i + 40])
            n += 1
            if n >= 20:
                break
            i = d.find(pat, i + 1)
        print("%d match(es)" % n)
        return 0

    if cmd == "elf":
        out = sys.argv[3]
        entry = h["export"] or h["init"]
        segs = [(h["code"][2], d[h["code"][0]:h["code"][0] + h["code"][1]])]
        if h["data"][1]:
            segs.append((h["data"][2], d[h["data"][0]:h["data"][0] + h["data"][1]]))
        elf_wrap(segs, entry, out)
        print("wrote %s entry=0x%08x segments=%d" % (out, entry, len(segs)))
        return 0

    print("unknown command " + cmd)
    return 1


if __name__ == "__main__":
    sys.exit(main())
