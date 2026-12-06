#!/bin/sh
# Write and/or verify one chunk of the firmware image through the VENDOR flash driver.
#
#   sh src/fwsc_write.sh <image-offset> <size> write|verify [image] [driver]
#
# One ADFU session per invocation, because the unit reboots itself every few minutes
# while it cannot boot the firmware. Keep <size> at 1 MiB so a session fits.
#
# Region bytes (ref/actions_flash/README.md, factory sequence):
#   0x40.. MBREC    0x46.. BREC    0xC0.. firmware image (write)
#   0x80.. image (read)            0xFF.. finalize
# NEVER write 0x40/0x46 from here: a wrong address there destroys the boot records.
set -eu

off=${1:?usage: fwsc_write.sh <offset> <size> write|verify [image] [driver]}
size=${2:?}
action=${3:?write or verify}
img=${4:-work/lfi_repaired.bin}
drv=${5:-fwscf644}

here=$(cd "$(dirname "$0")/.." && pwd)
cd "$here"
case "$img" in /*) imgabs=$img;; *) imgabs=$here/$img;; esac

[ -f work/nandinfo.bin ] || python3 -c "
d=open('capture/brec0.bin','rb').read()[0x80:0x100]
open('work/nandinfo.bin','wb').write(d)"

addr=$(python3 -c "print(hex(0xc0000000 + ($off >> 9)))")
out=$here/work/chunk_$(printf %06x "$off").bin

prep="chip 2157 blk_size 0x2000
  simple_switch 0x118000 $here/build/adfus.bin
  write_mem 0x11e000 0 0 $here/build/nandhwsc.bin
  exec_ret 0x11e000 -1
  write_mem 0x11e000 0 0 $here/ref/actions_fwsc/$drv.bin
  write_mem 0x125400 0 0 $here/work/nandinfo.bin
  exec_ret 0x11e200 -1"

cd "$here/ref/actions_flash"
case "$action" in
write)
	# shellcheck disable=SC2086
	./actions_dump $prep \
	  write_flash "$addr" "$off" "$size" "$imgabs" >/dev/null 2>&1 || true
	echo "offset 0x$(printf %06x "$off") written" ;;
verify)
	rm -f "$out"
	# shellcheck disable=SC2086
	./actions_dump $prep \
	  read_lfi "$off" "$size" "$out" >/dev/null 2>&1 || true
	python3 - "$imgabs" "$off" "$size" "$out" <<'PY'
import sys, os
img, off, size, out = sys.argv[1], int(sys.argv[2], 0), int(sys.argv[3], 0), sys.argv[4]
want = open(img, 'rb').read()[off:off + size]
if not os.path.exists(out):
    print("offset 0x%06x  NO READBACK" % off); sys.exit(1)
got = open(out, 'rb').read()
if got == want:
    print("offset 0x%06x  %d bytes  VERIFIED" % (off, size)); sys.exit(0)
n = sum(1 for i in range(0, min(len(got), len(want)), 512)
        if got[i:i+512] != want[i:i+512])
print("offset 0x%06x  MISMATCH: %d of %d pages differ (got %d bytes)"
      % (off, n, size // 512, len(got)))
sys.exit(1)
PY
	;;
*) echo "action must be write or verify" >&2; exit 2 ;;
esac
