#!/bin/sh
# Write and read back an ordered set of 1 MiB firmware blocks in one ADFU
# connection. Keep block 0 last because it contains the LFI header/directory.
#
#   IMG=src/build/cfw.bin sh src/fwsc_fix_blocks.sh 9 0
set -eu

if [ "$#" -lt 1 ]; then
  echo "usage: IMG=<image> sh src/fwsc_fix_blocks.sh <block>... (block 0 last)" >&2
  exit 2
fi
blocks="$*"
last=$(printf '%s\n' $blocks | tail -n 1)
[ "$last" = 0 ] || { echo "block 0 must be last" >&2; exit 2; }
IMG=${IMG:-src/build/cfw.bin}

here=$(cd "$(dirname "$0")/.." && pwd)
cd "$here"
case "$IMG" in
  /*) img=$IMG ;;
  *) img=$here/$IMG ;;
esac

python3 - "$img" $blocks <<'PY'
import sys
imgpath, *items = sys.argv[1:]
image = open(imgpath, "rb").read()
seen = set()
for text in items:
    block = int(text)
    if not 0 <= block <= 10 or block in seen:
        raise SystemExit(f"invalid or repeated block: {block}")
    seen.add(block)
    chunk = image[block * 0x100000:(block + 1) * 0x100000]
    if not chunk or len(chunk) % 512:
        raise SystemExit(f"invalid block {block} length {len(chunk)}")
    open(f"work/blk_{block}.bin", "wb").write(chunk)
    print(f"block {block}: {len(chunk)} bytes, sector 0x{block * 0x800:x}")
if items[-1] != "0":
    raise SystemExit("block 0 must be last")
PY

case "$("$here/src/adfu" status 2>/dev/null | head -1)" in
  *"ADFU mode"*) ;;
  *"mass-storage"*) "$here/src/adfu" reset >/dev/null 2>&1
                    "$here/src/adfu" wait >/dev/null 2>&1 ;;
  *) "$here/src/adfu" wait >/dev/null 2>&1 ;;
esac

set -- chip 2157 blk_size 0x2000 \
  simple_switch 0x118000 "$here/build/adfus.bin" \
  write_mem 0x11e000 0 0 "$here/build/nandhwsc.bin" \
  exec_ret 0x11e000 -1 \
  write_mem 0x11e000 0 0 "$here/work/fwsc644_patched.bin" \
  write_mem 0x125400 0 0 "$here/work/nandinfo.bin" \
  exec_ret 0x11e200 -1
for block in $blocks; do
  size=$(wc -c < "work/blk_$block.bin")
  addr=$(python3 -c "print(hex(0xc0000000 + $block*0x800))")
  byte_off=$(python3 -c "print('0x%x' % ($block*0x100000))")
  set -- "$@" \
    write_flash "$addr" 0 "$size" "$here/work/blk_$block.bin" \
    read_lfi "$byte_off" "$size" "$here/work/ver_$block.bin"
done

log="$here/work/fwsc_write_verify_blocks.log"
if ! (cd "$here/ref/actions_flash" && timeout 900 ./actions_dump "$@") >"$log" 2>&1; then
  cat "$log" >&2
  echo "multi-block write/readback failed; see $log" >&2
  exit 1
fi
cat "$log"
python3 - "$here" "$img" $blocks <<'PY'
import sys
from pathlib import Path
here, imgpath, *items = sys.argv[1:]
image = Path(imgpath).read_bytes()
for text in items:
    block = int(text)
    want = image[block * 0x100000:(block + 1) * 0x100000]
    path = Path(here) / "work" / f"ver_{block}.bin"
    if not path.exists():
        raise SystemExit(f"block {block}: NO READBACK")
    got = path.read_bytes()
    if got != want:
        pages = sum(got[i:i+512] != want[i:i+512]
                    for i in range(0, min(len(got), len(want)), 512))
        raise SystemExit(f"block {block}: MISMATCH {pages} pages")
    print(f"block {block}: VERIFIED ({len(want)} bytes)")
PY
