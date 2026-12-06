#!/usr/bin/env python3
"""Pick the instruction mode that really decodes an Actions firmware piece.

usage: archprobe.py TARGET [N]      TARGET = file or directory

Counting instructions alone is useless: capstone's 32-bit ARM and MIPS
decoders accept almost any 4-byte word.  The decisive test is branch sanity
- real ARM code branches *inside* its own segment, mis-decoded data does not.
"""
import glob
import os
import re
import sys

from capstone import (Cs, CS_ARCH_ARM, CS_ARCH_MIPS, CS_MODE_ARM, CS_MODE_BIG_ENDIAN,
                      CS_MODE_MIPS2, CS_MODE_MIPS32, CS_MODE_MIPS32R6, CS_MODE_THUMB,
                      CS_MODE_V8, CsError)

MODES = {
    "arm16":     (CS_ARCH_ARM, CS_MODE_ARM),
    "arm16be":   (CS_ARCH_ARM, CS_MODE_ARM | CS_MODE_BIG_ENDIAN),
    "arm32":     (CS_ARCH_ARM, CS_MODE_ARM | CS_MODE_THUMB),
    "arm32be":   (CS_ARCH_ARM, CS_MODE_ARM | CS_MODE_THUMB | CS_MODE_BIG_ENDIAN),
    "arm32v8":   (CS_ARCH_ARM, CS_MODE_ARM | CS_MODE_THUMB | CS_MODE_V8),
    "mips32":    (CS_ARCH_MIPS, CS_MODE_MIPS32),
    "mips32be":  (CS_ARCH_MIPS, CS_MODE_MIPS32 | CS_MODE_BIG_ENDIAN),
    "mips32r2":  (CS_ARCH_MIPS, CS_MODE_MIPS32 | CS_MODE_MIPS32R6),
    "mips32r2be": (CS_ARCH_MIPS, CS_MODE_MIPS32 | CS_MODE_MIPS32R6 | CS_MODE_BIG_ENDIAN),
    "mips16":    (CS_ARCH_MIPS, CS_MODE_MIPS32 | CS_MODE_MIPS2),
    "mips16be":  (CS_ARCH_MIPS, CS_MODE_MIPS32 | CS_MODE_MIPS2 | CS_MODE_BIG_ENDIAN),
}

# unconditional / conditional branch + call mnemonics whose target we can read
BRANCH = re.compile(r"^(b|bl|bls|bx|bxs|bne|bhs|bhc|ble|blt|bge|bgt|bhi|blo|bcc|bfc|"
                    r"cbz|cbnz|bfx|tbb|tbx|blx|blxs|bgn|bgns|bln|blns)$")
NUM = re.compile(r"#(0x[0-9a-f]+|-?0?[0-9]+)$", re.I)


def yqhx_header(d):
    if len(d) < 0x40 or d[4:8] != b"yqhx":
        return None
    g = lambda i: int.from_bytes(d[i:i + 4], "little")
    return {"code": (g(0x08), g(0x0c), g(0x10)), "data": (g(0x14), g(0x18), g(0x1c)),
            "bss": (g(0x20), g(0x24)), "init": g(0x28), "exit": g(0x2c),
            "extra": (g(0x30), g(0x34)), "export": g(0x3c)}


def evaluate(mode, buf, base, n):
    md = Cs(*MODES[mode])
    md.detail = True
    insns = ok = bad = consumed = 0
    err = None
    try:
        for i in md.disasm(buf, base):
            insns += 1
            consumed += i.size
            m = BRANCH.match(i.mnemonic)
            if m:
                t = NUM.search(i.op_str)
                if t:
                    v = int(t.group(1), 0)
                    if base <= v < base + len(buf):
                        ok += 1
                    else:
                        bad += 1
            if insns >= n:
                break
    except CsError as e:
        err = str(e)
    cov = float(consumed) / len(buf) if buf else 0.0
    return insns, ok, bad, cov, err


def main():
    target = sys.argv[1]
    n = int(sys.argv[2]) if len(sys.argv) > 2 else 400
    files = sorted(glob.glob(os.path.join(target, "*"))) if os.path.isdir(target) else [target]

    print("%-18s %7s %10s %-8s %6s %6s %6s %6s  %s" %
          ("file", "size", "base", "mode", "insns", "cov%", "brOK", "brBAD", "counts"))
    for path in files:
        data = open(path, "rb").read()
        h = yqhx_header(data)
        if h:
            off, size, base = h["code"]
            if size == 0:
                print("%-18s %7d %10s %s" % (os.path.basename(path), 0, "%08x" % base, "no code segment"))
                continue
            buf = data[off:off + min(size, n * 4)]
        else:
            off, size, base = 0, len(data), 0
            buf = data[:n * 4]

        rows = {}
        for m in MODES:
            insns, ok, bad, cov, err = evaluate(m, buf, base, n)
            rows[m] = (insns, ok, bad, cov, err)
        best = max(MODES, key=lambda m: (rows[m][1] - rows[m][2], rows[m][3], rows[m][0]))
        print("%-18s %7d %10s %-8s %6d %6.1f %6d %6d  %s" %
              (os.path.basename(path), len(buf), "%08x" % base, best,
               rows[best][0], 100 * rows[best][3], rows[best][1], rows[best][2],
               " ".join("%s:%d/%d" % (m, rows[m][1], rows[m][2]) for m in MODES)))


if __name__ == "__main__":
    main()
