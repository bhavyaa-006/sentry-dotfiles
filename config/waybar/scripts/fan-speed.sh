#!/usr/bin/env bash
for hwmon in /sys/class/hwmon/hwmon*; do
    if [ "$(cat "$hwmon/name" 2>/dev/null)" = "alienware_wmi" ]; then
        rpm=$(cat "$hwmon/fan${1}_input" 2>/dev/null)
        echo "${rpm:-N/A} RPM"
        exit
    fi
done
echo "N/A"
