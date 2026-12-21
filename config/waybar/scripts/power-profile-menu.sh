#!/usr/bin/env bash

current=$(powerprofilesctl get) || exit 1

available=$(powerprofilesctl list) || exit 1

options=()
profiles=()

for profile in performance balanced power-saver; do
    printf "%s
" "$available" | grep -qE "^[[:space:]*]*${profile}:" || continue

    case "$profile" in
        performance) label="󰓅  Performance" ;;
        balanced)    label="󰾅  Balanced" ;;
        power-saver) label="󰌪  Power Saver" ;;
    esac

    if [[ "$profile" == "$current" ]]; then
        label="$label  ✓"
    fi

    options+=("$label")
    profiles+=("$profile")
done

(( ${#options[@]} )) || exit 1

selected=$(printf "%s\n" "${options[@]}" | env LANG=en_US.UTF-8 LC_ALL=en_US.UTF-8 rofi -dmenu -i -no-custom -p "Power Profile" -format i)

[[ "$selected" =~ ^[0-9]+$ ]] || exit 0

profile="${profiles[$selected]}"
powerprofilesctl set "$profile" &&
    notify-send "Power Profile" "Switched to $profile"
