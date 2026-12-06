#!/bin/sh
# Read through the VENDOR NAND flash driver (fwscfNNN) instead of a hand-rolled
# register sequence. This is the production-tool path; see notes/80-nand-write-solved.md.
#
#   sh src/fwsc_read.sh <byte-offset> <byte-size> <outfile> [driver]
#   driver may be a name in ref/actions_fwsc or a path relative to the repo
#   root (for example: work/fwsc644_patched.bin).
#
# The three preparation steps that must not be skipped:
#   1. nandhwsc.bin  -> HWScanInfo (flash id + chip-record slot at 0x125400)
#   2. 128-byte chip record -> 0x125400   (from capture/brec0.bin[0x80:0x100])
#   3. fwscfNNN.bin -> 0x11E000, call +0x200, expect status "NAFWSC"
set -eu
off=${1:?usage: fwsc_read.sh <offset> <size> <out> [driver]}
size=${2:?}
out=${3:?}
drv=${4:-fwscf644}

here=$(cd "$(dirname "$0")/.." && pwd)
case "$drv" in
  /*) driver=$drv ;;
  *.bin) driver=$here/$drv ;;
  *) driver=$here/ref/actions_fwsc/$drv.bin ;;
esac
case "$out" in
  /*) ;;
  *) out=$here/$out ;;
esac
[ -f "$driver" ] || { echo "No such flash driver: $driver" >&2; exit 1; }
[ -f "$here/work/nandinfo.bin" ] || python3 -c "
import sys
d=open('$here/capture/brec0.bin','rb').read()[0x80:0x100]
open('$here/work/nandinfo.bin','wb').write(d)
print('[prep] work/nandinfo.bin <- brec0.bin[0x80:0x100] (128-byte chip record)')
"

cd "$here/ref/actions_flash"
exec ./actions_dump chip 2157 blk_size 0x4000 \
  simple_switch 0x118000 "$here/build/adfus.bin" \
  write_mem 0x11e000 0 0 "$here/build/nandhwsc.bin" \
  exec_ret 0x11e000 -1 \
  write_mem 0x11e000 0 0 "$driver" \
  write_mem 0x125400 0 0 "$here/work/nandinfo.bin" \
  exec_ret 0x11e200 -1 \
  read_lfi "$off" "$size" "$out"
