#!/bin/sh
# Keep the unit in ADFU mode: whenever it reboots into mass-storage
# ("HS USB FlashDisk", 20d6:2101 / 10d6:1101), switch it right back.
#
#   sh src/adfu_keeper.sh          # foreground, Ctrl-C to stop
#
# The device reboots out of ADFU sessions into the (now working) firmware,
# so a host-side loop is the only way to run many sessions back to back.
cd "$(dirname "$0")/.." || exit 1
while :; do
    pid=$(lsusb 2>/dev/null | grep -oE "10d6:1101|20d6:2101" | head -1)
    if [ -n "$pid" ]; then
        echo "$(date +%T) mass-storage detected ($pid) -> switching to ADFU"
        ./src/adfu reset >/dev/null 2>&1
    fi
    sleep 2
done
