#!/usr/bin/env bash

DIR="$HOME/Pictures/Wallpapers"

exec 9>"${XDG_RUNTIME_DIR:-/tmp}/wallpaper-slideshow-${HYPRLAND_INSTANCE_SIGNATURE}.lock"
flock -n 9 || exit 0

current_pid=""
trap ":" USR1
 echo $$ > "${XDG_RUNTIME_DIR:-/tmp}/wallpaper-slideshow-${HYPRLAND_INSTANCE_SIGNATURE}.pid"
last=""

trap "exit 0" TERM INT
trap "if [[ -n \$current_pid ]]; then kill \$current_pid 2>/dev/null || true; fi" EXIT

while true; do
    mapfile -d "" -t wallpapers < <(
        find "$DIR" -type f \( \
            -iname "*.jpg" -o \
            -iname "*.jpeg" -o \
            -iname "*.png" -o \
            -iname "*.webp" \
        \) -print0 9>&- | shuf -z 9>&-
    )

    if (( ${#wallpapers[@]} == 0 )); then
        sleep 10 9>&-
        continue
    fi

    if (( ${#wallpapers[@]} > 1 )) && [[ "${wallpapers[0]}" == "$last" ]]; then
        temp="${wallpapers[0]}"
        wallpapers[0]="${wallpapers[1]}"
        wallpapers[1]="$temp"
    fi

    for wallpaper in "${wallpapers[@]}"; do
        [[ -f "$wallpaper" ]] || continue

        swaybg -i "$wallpaper" -m fill 9>&- &
        new_pid=$!

        sleep 1 9>&-

        if ! kill -0 "$new_pid" 2>/dev/null; then
            continue
        fi

        if [[ -n "$current_pid" ]]; then
            kill "$current_pid" 2>/dev/null || true
        fi

        current_pid="$new_pid"
        last="$wallpaper"

        sleep 600 9>&- &
        timer_pid=$!
        wait "$timer_pid" || true
        kill "$timer_pid" 2>/dev/null || true
    done
done
