#!/usr/bin/env python3
"""Disassemble Actions firmware pieces with capstone.

Subcommands
  single FILE [SEGMENT] [BASE] [MODE]   one segment of one file
  probe   TARGET [N]                   which mode really decodes a file/dir
  batch   DIR OUTDIR [N]               write <name>.<seg>.asm for every yqhx file
  rom     FILE [BASE]                  the 64 KiB Boot ROM (16-bit ARM)

FILE      an unpacked .DRV/.AP/.AL (yqhx container) or a bare blob
SEGMENT   code | data | bss | extra | raw   (default code)
BASE      runtime address; taken from the yqhx header when omitted
MODE      arm16 | arm32 | arm16be | arm32be | arm32v8 | mips* (see MODES)

Measured on this device (chip id 0x3051 = ATJ2157, ARM - not MIPS):
  * Boot ROM capture/rom_0_64K.bin  -> arm16   (ARM SDK 1.x 16-bit ARMJ)
  * .AP / .DRV / .AL code segments  -> arm32   (mixed 16-bit ARMv5TE + 32-bit Thumb2)
  * MIPS modes decode 0 plausible branches anywhere in the image

Mode selection uses branch sanity, not instruction counts: capstone's 32-bit
ARM and MIPS decoders accept nearly any 4-byte word, so only branches that
land inside the segment prove a mode is right.

capstone 5 API (this is what broke the old revision of this script):
  * one disassembler class:  Cs(arch, mode)
  * md.detail = True, otherwise every instruction raises CS_ERR_DETAIL
  * fields are .mnemonic / .op_str / .size   (not opname / arg_str)
  * md.skipdata = True lets the listing walk over data islands in code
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

BRANCH = re.compile(r"^(b|bl|bls|bx|bxs|bne|bhs|bhc|ble|blt|bge|bgt|bhi|blo|bcc|bfc|"
                    r"cbz|cbnz|bfx|tbb|tbx|blx|blxs|bgn|bgns|bln|blns)$")
NUM = re.compile(r"#(0x[0-9a-f]+|-?0?[0-9]+)$", re.I)
SKIPMN = ".data"


def yqhx_header(d):
    if len(d) < 0x40 or d[4:8] != b"yqhx":
        return None
    g = lambda i: int.from_bytes(d[i:i + 4], "little")
    return {"code": (g(0x08), g(0x0c), g(0x10)), "data": (g(0x14), g(0x18), g(0x1c)),
            "bss": (g(0x20), g(0x24)), "init": g(0x28), "exit": g(0x2c),
            "extra": (g(0x30), g(0x34)), "export": g(0x3c)}


def segment_of(path, seg, base_override=None):
    d = open(path, "rb").read()
    h = yqhx_header(d)
    if h is None:
        return d, (base_override or 0), None
    if seg == "raw":
        return d, (base_override or 0), h
    if seg in ("code", "data"):
        off, size, base = h[seg]
        return d[off:off + size], (base_override or base), h
    if seg == "extra":
        off, size = h["extra"]
        return d[off:off + size], (base_override or h["code"][2]), h
    if seg == "bss":
        size, base = h["bss"]
        return b"", base, h
    raise SystemExit("unknown segment %r" % seg)


def make_disassembler(mode, skip=True):
    md = Cs(*MODES[mode])
    md.detail = True
    if skip:
        md.skipdata = True
        md.skipdata_mnem = SKIPMN
    return md


def listing(buf, base, mode, limit=0, skip=True):
    md = make_disassembler(mode, skip)
    out, n, skipped, err = [], 0, 0, None
    try:
        for i in md.disasm(buf, base):
            if i.mnemonic == SKIPMN:
                skipped += 1
                out.append("%08x  %-10s ; %s" % (i.address, SKIPMN, i.bytes.hex()))
            else:
                out.append("%08x  %-10s %s" % (i.address, i.mnemonic, i.op_str))
                n += 1
            if limit and n >= limit:
                break
    except CsError as e:
        err = str(e)
    return out, n, skipped, err


def branch_score(mode, buf, base, n):
    md = make_disassembler(mode, skip=False)
    ok = bad = insns = 0
    try:
        for i in md.disasm(buf, base):
            insns += 1
            if BRANCH.match(i.mnemonic):
                t = NUM.search(i.op_str)
                if t:
                    v = int(t.group(1), 0)
                    if base <= v < base + len(buf):
                        ok += 1
                    else:
                        bad += 1
            if insns >= n:
                break
    except CsError:
        pass
    return ok, bad, insns


def pick_mode(buf, base, n=400):
    scored = {m: branch_score(m, buf, base, n) for m in MODES}
    return max(MODES, key=lambda m: (scored[m][0], -scored[m][1], scored[m][2])), scored


def cmd_single(args):
    path = args[0]
    seg = args[1] if len(args) > 1 else "code"
    base = int(args[2], 0) if len(args) > 2 and args[2] not in ("-", "") else None
    mode = args[3] if len(args) > 3 and args[3] != "auto" else None
    buf, base, h = segment_of(path, seg, base)
    if h:
        sys.stderr.write("yqhx %s code=%s data=%s extra=%s export=%08x\n" %
                         (os.path.basename(path), h["code"], h["data"], h["extra"], h["export"]))
    if mode is None:
        mode, _ = pick_mode(buf, base)
        sys.stderr.write("picked mode %s\n" % mode)
    lines, n, skipped, err = listing(buf, base, mode)
    mark = h and seg == "code" and h["export"] and base <= h["export"] < base + len(buf)
    for l in lines:
        if mark and l[:8] == "%08x" % (h["export"] & ~1):
            l += "   <== export"
        print(l)
    if err:
        print("<stopped: %s>" % err)
    sys.stderr.write("%d insns, %d skipped bytes-groups\n" % (n, skipped))


def cmd_probe(args):
    target = args[0]
    n = int(args[1]) if len(args) > 1 else 400
    files = sorted(glob.glob(os.path.join(target, "*"))) if os.path.isdir(target) else [target]
    print("%-18s %7s %10s %-9s %6s %6s %6s   per-mode branch ok/bad" %
          ("file", "bytes", "base", "mode", "insns", "brOK", "brBAD"))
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
        mode, scored = pick_mode(buf, base, n)
        print("%-18s %7d %10s %-9s %6d %6d %6d   %s" %
              (os.path.basename(path), len(buf), "%08x" % base, mode,
               scored[mode][2], scored[mode][0], scored[mode][1],
               " ".join("%s:%d/%d" % (m, scored[m][0], scored[m][1]) for m in MODES)))


def cmd_batch(args):
    src, outdir = args[0], args[1]
    limit = int(args[2]) if len(args) > 2 else 0
    os.makedirs(outdir, exist_ok=True)
    print("%-18s %8s %10s %-9s %7s %6s %s" % ("file", "code", "base", "mode", "insns", "skip", "note"))
    for path in sorted(glob.glob(os.path.join(src, "*"))):
        d = open(path, "rb").read()
        h = yqhx_header(d)
        if h is None:
            continue
        off, size, base = h["code"]
        if size == 0:
            continue
        mode, _ = pick_mode(d[off:off + min(size, 1600)], base)
        lines, n, skipped, err = listing(d[off:off + size], base, mode, limit)
        dst = os.path.join(outdir, os.path.basename(path) + ".code.asm")
        with open(dst, "w") as f:
            f.write("; %s  code seg file=0x%x..0x%x runtime=0x%x..0x%x mode=%s insns=%d skipped=%d\n" %
                    (os.path.basename(path), off, off + size, base, base + size, mode, n, skipped))
            if h["export"]:
                f.write("; export=0x%x init=0x%x exit=0x%x data=0x%x..0x%x extra(file off,size)=0x%x,0x%x\n" %
                        (h["export"], h["init"], h["exit"], h["data"][2], h["data"][2] + h["data"][1],
                         h["extra"][0], h["extra"][1]))
            f.write("\n".join(lines))
            if err:
                f.write("\n; stopped: %s\n" % err)
            f.write("\n")
        print("%-18s %8d %10s %-9s %7d %6d %s" % (os.path.basename(path), size, "%08x" % base,
                                                  mode, n, skipped, err or dst))


def cmd_rom(args):
    path = args[0]
    base = int(args[1], 0) if len(args) > 1 else 0
    mode = args[2] if len(args) > 2 else "arm16"
    d = open(path, "rb").read()
    lines, n, skipped, err = listing(d, base, mode)
    for l in lines:
        print(l)
    sys.stderr.write("%d insns, %d skipped groups, err=%s\n" % (n, skipped, err))


if __name__ == "__main__":
    if len(sys.argv) < 2 or sys.argv[1] in ("-h", "--help"):
        print(__doc__)
        sys.exit(2)
    cmd, rest = sys.argv[1], sys.argv[2:]
    {"single": cmd_single, "probe": cmd_probe, "batch": cmd_batch, "rom": cmd_rom}[cmd](rest)
