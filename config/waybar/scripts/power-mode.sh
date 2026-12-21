#!/usr/bin/env bash

choice=$(printf "Performance\nBalanced\nSilent\n" | rofi -dmenu -i -p "Power Profile")

case "$choice" in
    Performance) powerprofilesctl set performance ;;
    Balanced) powerprofilesctl set balanced ;;
    Silent) powerprofilesctl set power-saver ;;
esac
