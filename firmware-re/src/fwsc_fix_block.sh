#!/bin/sh
# Repair one 1 MiB LFI block through the vendor flash driver (patched header).
#
#   sh src/fwsc_fix_block.sh <block> [write|verify|write_verify]
#
# Semantics learned the hard way (notes/81 §86):
#   - write_flash's <offset> arg does NOT advance the source pointer; the tool
#     always sends from the file start. So each chunk is dd'ed into its own file.
#   - the driver allocates a FRESH physical block per logical block and writes a
#     new "ff 40 <n>" tag (that is why block 2 landed at physical 0x77).
#   - 1 MiB = 0x800 sectors; block k -> CDB sector k*0x800, addr 0xc0000000+k*0x800.
#   - the driver retires the old physical block when a logical block is
#     rewritten, so any block (including 0 and 1) can safely be re-flashed.
#     A stock restore only needs 2..10; the CFW image differs everywhere
#     because entries shift by 512 bytes, so flash 0..10.
#   - IMG selects the image and is used for both write and verify.
set -eu
blk=${1:?usage: fwsc_fix_block.sh <block 0..10> [write|verify]  (IMG= overrides image)}
action=${2:-write}
IMG=${IMG:-work/lfi_repaired.bin}

here=$(cd "$(dirname "$0")/.." && pwd)
cd "$here"
case "$IMG" in
  /*) img=$IMG ;;
  *) img=$here/$IMG ;;
esac

python3 - "$blk" "$img" <<'PY2'
import sys
blk = int(sys.argv[1])
img = open(sys.argv[2],'rb').read()
chunk = img[blk*0x800*512:(blk+1)*0x800*512]
if not chunk:
    raise SystemExit("block %d: empty" % blk)
open('work/blk_%d.bin' % blk,'wb').write(chunk)
print("block %d: %d bytes, sector 0x%x" % (blk, len(chunk), blk*0x800))
PY2
sz=$(wc -c < work/blk_$blk.bin)

sector=$(python3 -c "print('%x' % ($blk*0x800))")
byte_off=$(python3 -c "print('0x%x' % ($blk*0x100000))")
addr=$(python3 -c "print(hex(0xc0000000 + $blk*0x800))")

# the unit now boots back to normal firmware after every session:
# make sure we are in ADFU before talking to it
case "$("$here/src/adfu" status 2>/dev/null | head -1)" in
  *"ADFU mode"*) ;;
  *"mass-storage"*) "$here/src/adfu" reset >/dev/null 2>&1 || true
                    "$here/src/adfu" wait >/dev/null 2>&1 || true ;;
  *) "$here/src/adfu" wait >/dev/null 2>&1 || true ;;
esac

cd ref/actions_flash
if [ "$action" = write ]; then
  log="$here/work/fwsc_${action}_$blk.log"
  if ! timeout 600 ./actions_dump chip 2157 blk_size 0x2000 \
    simple_switch 0x118000 "$here/build/adfus.bin" \
    write_mem 0x11e000 0 0 "$here/build/nandhwsc.bin" \
    exec_ret 0x11e000 -1 \
    write_mem 0x11e000 0 0 "$here/work/fwsc644_patched.bin" \
    write_mem 0x125400 0 0 "$here/work/nandinfo.bin" \
    exec_ret 0x11e200 -1 \
    write_flash "$addr" 0 "$sz" "$here/work/blk_$blk.bin" >"$log" 2>&1; then
    cat "$log" >&2
    echo "block $blk: write command failed; see $log" >&2
    exit 1
  fi
  cat "$log"
  echo "block $blk: written ($sz bytes at sector 0x$sector)"
elif [ "$action" = verify ]; then
  log="$here/work/fwsc_${action}_$blk.log"
  rm -f "$here/work/ver_$blk.bin"
  if ! timeout 600 ./actions_dump chip 2157 blk_size 0x2000 \
    simple_switch 0x118000 "$here/build/adfus.bin" \
    write_mem 0x11e000 0 0 "$here/build/nandhwsc.bin" \
    exec_ret 0x11e000 -1 \
    write_mem 0x11e000 0 0 "$here/work/fwsc644_patched.bin" \
    write_mem 0x125400 0 0 "$here/work/nandinfo.bin" \
    exec_ret 0x11e200 -1 \
    read_lfi "$byte_off" "$sz" "$here/work/ver_$blk.bin" >"$log" 2>&1; then
    cat "$log" >&2
    echo "block $blk: read command failed; see $log" >&2
    exit 1
  fi
  cat "$log"
  python3 - "$here" "$blk" "$img" <<'PY'
import sys
here, blk, imgpath = sys.argv[1], sys.argv[2], sys.argv[3]
img = open(imgpath,"rb").read()
k = int(blk)
s = img[k*0x800*512:(k+1)*0x800*512]
try:
    got = open(f"{here}/work/ver_{blk}.bin","rb").read()
except FileNotFoundError:
    print(f"block {blk}: NO READBACK"); sys.exit(1)
if got == s:
    print(f"block {blk}: VERIFIED ({len(s)} bytes)")
else:
    n = sum(1 for i in range(0, min(len(got),len(s)), 512) if got[i:i+512]!=s[i:i+512])
    print(f"block {blk}: MISMATCH {n}/{len(s)//512} pages"); sys.exit(1)
PY
elif [ "$action" = write_verify ]; then
  # Keep the USB/ADFU session open across programming and readback. Some units
  # leave ADFU as soon as actions_dump disconnects, so separate write and
  # verify invocations can race the normal firmware reboot.
  log="$here/work/fwsc_${action}_$blk.log"
  rm -f "$here/work/ver_$blk.bin"
  if ! timeout 600 ./actions_dump chip 2157 blk_size 0x2000 \
    simple_switch 0x118000 "$here/build/adfus.bin" \
    write_mem 0x11e000 0 0 "$here/build/nandhwsc.bin" \
    exec_ret 0x11e000 -1 \
    write_mem 0x11e000 0 0 "$here/work/fwsc644_patched.bin" \
    write_mem 0x125400 0 0 "$here/work/nandinfo.bin" \
    exec_ret 0x11e200 -1 \
    write_flash "$addr" 0 "$sz" "$here/work/blk_$blk.bin" \
    read_lfi "$byte_off" "$sz" "$here/work/ver_$blk.bin" >"$log" 2>&1; then
    cat "$log" >&2
    echo "block $blk: write/readback session failed; see $log" >&2
    exit 1
  fi
  cat "$log"
  python3 - "$here" "$blk" "$img" <<'PY'
import sys
here, blk, imgpath = sys.argv[1], sys.argv[2], sys.argv[3]
img = open(imgpath,"rb").read()
k = int(blk)
s = img[k*0x800*512:(k+1)*0x800*512]
try:
    got = open(f"{here}/work/ver_{blk}.bin","rb").read()
except FileNotFoundError:
    print(f"block {blk}: NO READBACK"); sys.exit(1)
if got == s:
    print(f"block {blk}: VERIFIED ({len(s)} bytes)")
else:
    n = sum(1 for i in range(0, min(len(got),len(s)), 512) if got[i:i+512]!=s[i:i+512])
    print(f"block {blk}: MISMATCH {n}/{len(s)//512} pages"); sys.exit(1)
PY
else
  echo "action must be write, verify, or write_verify" >&2
  exit 2
fi
