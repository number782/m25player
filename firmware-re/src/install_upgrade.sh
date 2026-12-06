#!/bin/sh
# Copy a firmware image to the device's FAT volume as UPGRADE.HEX, then verify
# the copy byte-for-byte.
#
#   sh src/install_upgrade.sh work/UPGRADE.HEX /run/media/$USER/VOICE
#   sh src/install_upgrade.sh work/hello_fw.bin /run/media/$USER/VOICE
#
# The name must stay 8.3 uppercase: FWUPDATE.AP looks for the 8.3 short name
# "UPGRADE HEX" (and a UTF-16LE LFN "UPGRADE.HEX") on the card.
set -eu

img=${1:?usage: install_upgrade.sh <image> <mountpoint>}
mnt=${2:?usage: install_upgrade.sh <image> <mountpoint>}

[ -f "$img" ] || { echo "no such image: $img" >&2; exit 1; }
[ -d "$mnt" ] || { echo "no such mountpoint: $mnt" >&2; exit 1; }

dst="$mnt/UPGRADE.HEX"

size=$(wc -c < "$img")
if [ "$size" -ne 11284992 ]; then
    printf 'warning: %s is %s bytes, expected 11284992 (0xac3200)\n' "$img" "$size" >&2
fi

echo "copying $img -> $dst ($size bytes)"
cp "$img" "$dst"
sync

echo "verifying"
if cmp -s "$img" "$dst"; then
    echo "OK  copy is identical"
    md5sum "$dst"
else
    echo "MISMATCH: copy does not match source" >&2
    exit 1
fi
