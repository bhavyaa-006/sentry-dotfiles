#!/usr/bin/env bash

choice=$(printf "󰐥  Power Off\n󰌾  Lock Screen\n󰜉  Restart\n󰍃  Logout\n" | rofi -dmenu -i -p "Power Menu")

case "$choice" in
    *"Lock Screen")
        hyprlock
        exit
        ;;
    *"Power Off"|*"Restart"|*"Logout")
        confirm=$(printf "󰅖  Cancel\n󰄬  Confirm\n" | rofi -dmenu -p "Are you sure?")
        [[ "$confirm" == *"Confirm" ]] || exit 0
        ;;
    *) exit 0 ;;
esac

case "$choice" in
    *"Power Off") systemctl poweroff ;;
    *"Restart") systemctl reboot ;;
    *"Logout") loginctl terminate-session "$XDG_SESSION_ID" ;;
esac
