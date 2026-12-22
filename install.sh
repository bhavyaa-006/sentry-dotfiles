#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
STAMP="$(date +%Y%m%d-%H%M%S)"
BACKUP="$HOME/.local/state/sentry-backups/$STAMP"

echo "=== SENTRY RICE RESTORATION ==="
echo "Existing configuration backups: $BACKUP"
echo "Review monitor settings and hardware-specific scripts first."

read -r -p "Install the Sentry rice? [y/N] " answer
[[ "$answer" == "y" || "$answer" == "Y" ]] || exit 0

mkdir -p "$BACKUP" "$HOME/.config"

if ! command -v rsync >/dev/null; then
    sudo pacman -S --needed rsync
fi

read -r -p "Install available desktop dependencies? [y/N] " deps

if [[ "$deps" == "y" || "$deps" == "Y" ]]; then
    available=()

    while IFS= read -r pkg; do
        if pacman -Si "$pkg" >/dev/null 2>&1; then
            available+=("$pkg")
        else
            echo "Unavailable package, install manually: $pkg"
        fi
    done < "$ROOT/packages.txt"

    if (( ${#available[@]} > 0 )); then
        sudo pacman -S --needed "${available[@]}"
    fi
fi

for source in "$ROOT/config/"*; do
    [[ -e "$source" ]] || continue
    name="$(basename "$source")"
    target="$HOME/.config/$name"

    if [[ -e "$target" ]]; then
        cp -a "$target" "$BACKUP/"
    fi

    if [[ -d "$source" ]]; then
        mkdir -p "$target"
        rsync -rpt "$source/" "$target/"
    else
        cp "$source" "$target"
    fi

    echo "Restored: $name"
done

mkdir -p "$HOME/.local/share" "$HOME/Pictures/Wallpapers" "$HOME/.local/bin"

# Install the Sentry NowPlaying controller without replacing other local tools.
if [[ -f "$ROOT/local/bin/nowplaying" ]]; then
    target="$HOME/.local/bin/nowplaying"
    if [[ -e "$target" || -L "$target" ]]; then
        mkdir -p "$BACKUP/local-bin"
        cp -a "$target" "$BACKUP/local-bin/"
    fi
    install -m 0755 "$ROOT/local/bin/nowplaying" "$target"
    echo "Restored: $target"
fi

if [[ -d "$ROOT/local/share/themes" ]]; then
    mkdir -p "$HOME/.local/share/themes"

    if [[ -d "$HOME/.local/share/themes/Sentry" ]]; then
        cp -a "$HOME/.local/share/themes/Sentry" \
            "$BACKUP/Sentry-theme"
    fi

    rsync -rpt "$ROOT/local/share/themes/" \
        "$HOME/.local/share/themes/"
fi

if [[ -d "$ROOT/local/share/icons" ]]; then
    mkdir -p "$HOME/.local/share/icons"
    rsync -rpt --ignore-existing "$ROOT/local/share/icons/" \
        "$HOME/.local/share/icons/"
fi

rsync -rpt --ignore-existing "$ROOT/wallpapers/" \
    "$HOME/Pictures/Wallpapers/"

echo
echo "Restoration complete."
echo "Original configurations: $BACKUP"
echo "Review hardware-specific settings before starting Hyprland."
echo "Optional applications and AUR packages require manual installation."
echo "No reboot or compositor reload has been performed."
