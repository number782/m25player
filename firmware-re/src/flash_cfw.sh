#!/usr/bin/env bash
# Build and flash src/build/cfw.bin through the patched ATJ2157 vendor NAND driver.
# Writes and reads back each block in one ADFU session; block 0 is last.
set -euo pipefail

here=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
cd "$here"

image=src/build/cfw.bin
expected_size=11284992

# Always rebuild from the current source. This prevents a stale work/cfw.bin
# from silently being flashed after the firmware builder has changed.
./src/build_cfw.sh

for file in \
  "$image" \
  build/adfus.bin \
  build/nandhwsc.bin \
  work/fwsc644_patched.bin \
  work/nandinfo.bin \
  ref/actions_flash/actions_dump \
  src/fwsc_fix_block.sh
do
  [[ -f "$file" ]] || { echo "Missing required file: $file" >&2; exit 1; }
done

python3 - "$image" "$expected_size" <<'PY'
from pathlib import Path
import hashlib
import sys

image_path, size_text = sys.argv[1:]
image = Path(image_path).read_bytes()
expected_size = int(size_text)
if len(image) != expected_size:
    raise SystemExit(f"Unexpected CFW size: {len(image)} (expected {expected_size})")

sys.path.insert(0, "src")
import build_hello_fw as B
entries = B.read_dir(image)
def one(name):
    hits = [e for e in entries if e["name"].replace(" ", "") == name.replace(" ", "")]
    if len(hits) != 1:
        raise SystemExit(f"Expected one {name} in {image_path}, found {len(hits)}")
    return hits[0]["data"]

cfg = one("CONFIG TXT")
expected = b"MAINMENU_AP_ID_ARRAY = 0[0,7,11,8,4,10,9];"
if cfg.count(expected) != 1:
    raise SystemExit(f"{image_path} does not have the expected menu array")
if cfg.count(b"SETTING_AP_ID_AUTORUN_SET = 0[0,0];") != 1:
    raise SystemExit(f"{image_path} does not force auto-run off")
mainmenu = one("MAINMENU AP")
if mainmenu[0x4830:0x4832] != bytes.fromhex("26e0"):
    raise SystemExit(f"{image_path} does not suppress MAINMENU startup auto-run")
spc = one("CONFIG SPC")
start = spc.find(b"key=SETTING_AP_ID_AUTORUN_SET;")
end = spc.find(b"\n\n", start)
if start < 0 or end < 0 or b"RANGE=0,0;" not in spc[start:end]:
    raise SystemExit(f"{image_path} still allows auto-run in CONFIG.SPC")
if one("HELLO AP")[4:8] != b"yqhx" or "Hello test".encode("utf-16le") not in one("TOOLS STY"):
    raise SystemExit(f"{image_path} is missing the Hello test app/menu label")
print(f"validated flash image: {image_path}")
print(f"image SHA-256: {hashlib.sha256(image).hexdigest()}")
print("active menu array: [0, 7, 11, 8, 4, 10, 9]")

for block in range(11):
    chunk = image[block * 0x100000:(block + 1) * 0x100000]
    if not chunk or len(chunk) % 512:
        raise SystemExit(f"Invalid size for block {block}: {len(chunk)}")
    print(f"block {block}: {len(chunk)} bytes", flush=True)
PY

for block in {1..10} 0; do
  echo "Writing and verifying block $block in one ADFU session"
  IMG="$image" ./src/fwsc_fix_block.sh "$block" write_verify
done

echo "All 11 CFW blocks were read-back verified; block 0 was written last."
