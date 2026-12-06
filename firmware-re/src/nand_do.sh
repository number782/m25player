#!/bin/sh
# Run one NAND payload command in a single ADFU session.
#
#   sh src/nand_do.sh <mode> <page> <pattern> [bsel-code]
#
# mode 0 = read the page, 1 = erase+program+verify, 2 = scan pages
# (<pattern> carries the scan count for mode 2)
#
# Why this exists: issuing the commands while the unit is not yet in ADFU makes
# everything appear to hang, and the work only lands when the device is replugged.
# So this script first gets the unit into ADFU and waits for it to answer, and only
# then starts the single actions_dump invocation that loads adfus, uploads the
# payload and executes it -- all in one session, as required.
set -u

mode=${1:?usage: nand_do.sh <mode> <page> <pattern> [bsel-code]}
page=${2:?usage: nand_do.sh <mode> <page> <pattern> [bsel-code]}
pat=${3:-0}
bsel=${4:-1}
len=${5:-0x100}

here=$(cd "$(dirname "$0")/.." && pwd)
afdu="$here/src/adfu"
afdir="$here/ref/actions_flash"

# 1. get into ADFU ------------------------------------------------------------
state=$("$afdu" status 2>&1 | head -1)
case "$state" in
    *"ADFU mode"*)
        echo "[adfu] already in ADFU mode"
        ;;
    *"mass-storage mode"*)
        echo "[adfu] switching mass-storage -> ADFU"
        "$afdu" reset || exit 1
        ;;
    *)
        echo "[adfu] no device; waiting up to 60s (power it on / plug it in)"
        "$afdu" wait || exit 1
        ;;
esac

# 2. make sure it answers before starting the chain ---------------------------
if ! "$afdu" info >/dev/null 2>&1; then
    echo "[adfu] device present but not answering; waiting for ADFU..."
    "$afdu" wait >/dev/null 2>&1 || exit 1
fi

# 3. build the control block and run everything in ONE invocation ------------
python3 - "$mode" "$page" "$pat" "$bsel" "$here/work/nw_cmd.bin" <<'PY'
import struct, sys
mode, page, pat, bsel, out = (int(sys.argv[1],0), int(sys.argv[2],0),
                              int(sys.argv[3],0), int(sys.argv[4],0), sys.argv[5])
open(out, "wb").write(struct.pack("<IIII", mode, page, pat, bsel))
print("[cmd] mode=%d page=0x%x pattern/count=0x%x bsel=%d" % (mode, page, pat, bsel))
PY

cd "$afdir" || exit 1
exec ./actions_dump chip 2157 \
    simple_switch 0x118000 "$here/build/adfus.bin" \
    write_mem 0x11e000 0 0 "$here/build/nandwrite.bin" \
    write_mem 0x11ffe0 0 0 "$here/work/nw_cmd.bin" \
    exec_ret 0x11e000 "$len"
