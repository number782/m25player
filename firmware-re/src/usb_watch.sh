#!/bin/sh
# Watch the Actions device appear/disappear and report the USB mode.
#
#   sh src/usb_watch.sh [seconds]     # default 300
#
# Useful while swapping cables/ports: it prints every successful enumeration and
# every drop. If you see "device descriptor read/64, error -71" or
# "Device not responding to setup address" instead of a successful enumeration,
# the problem is the cable/port/power, not the firmware.
set -u
dur=${1:-300}

journalctl -k -f --since now 2>/dev/null \
  | grep --line-buffered -iE 'idVendor=(10d6|20d6)|usb-storage|scsi host|error -71|not responding to setup address|descriptor read' &
J=$!

end=$(( $(date +%s) + dur ))
seen=""
while [ "$(date +%s)" -lt "$end" ]; do
    u=$(lsusb | grep -E '10d6|20d6')
    if [ -n "$u" ] && [ "$u" != "$seen" ]; then
        echo ">>> ENUMERATED: $u"
        seen=$u
        case "$u" in
            *10d6:10d6*|*20d6:20d6*) echo "    ADFU mode (recovery) - no FAT volume" ;;
            *)                        echo "    mass-storage mode - FAT volume should appear" ;;
        esac
        lsblk -no NAME,LABEL,FSTYPE | grep -viE 'nvme|mmcblk0 |zd0|zram' | sed 's/^/    /'
    elif [ -z "$u" ] && [ -n "$seen" ]; then
        echo ">>> DISAPPEARED"
        seen=""
    fi
    sleep 0.5
done
kill $J 2>/dev/null
echo "watch finished"
