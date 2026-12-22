<div align="center">

# S E N T R Y

**A monochrome desktop. A quieter workspace.**

CachyOS &nbsp; / &nbsp; Hyprland &nbsp; / &nbsp; Wayland

[![CachyOS](https://img.shields.io/badge/OS-CachyOS-222222?style=flat-square&labelColor=191919)](https://cachyos.org/)
[![Hyprland](https://img.shields.io/badge/WM-Hyprland-444444?style=flat-square&labelColor=191919)](https://hypr.land/)
[![Alacritty](https://img.shields.io/badge/Terminal-Alacritty-555555?style=flat-square&labelColor=191919)](https://alacritty.org/)
[![Theme](https://img.shields.io/badge/Theme-Monochrome-cccccc?style=flat-square&labelColor=191919)](#palette)

<br>

<img src="screenshots/desktop.webp" alt="Sentry desktop with Fastfetch, Starship, Sigye, an audio visualizer and btop" width="100%">

<sub>THE DESKTOP &nbsp; — &nbsp; TRANSLUCENT SURFACES · GRAYSCALE DETAILS · TILED WORKSPACES</sub>

<br><br>

[Overview](#overview) &nbsp;·&nbsp; [Stack](#stack) &nbsp;·&nbsp; [Palette](#palette) &nbsp;·&nbsp; [Keybindings](#keybindings) &nbsp;·&nbsp; [Restore](#restore)

</div>

---

## Overview

**Sentry** is my personal Linux rice, built on CachyOS and Hyprland. The aim is simple: strip away visual noise without sacrificing the controls I use throughout the day.

Charcoal panels, soft white type and transparent windows allow the wallpaper to set the atmosphere. Everything from the shell prompt to the application launcher follows the same restrained visual language.

<table>
<tr>
<td width="52%" valign="middle">
<img src="screenshots/launcher.webp" alt="Sentry Rofi launcher with monochrome surfaces and application icons" width="100%">
</td>
<td width="48%" valign="middle">

<h3>The launcher</h3>

Rofi presents applications in a compact, dark search panel with subtle borders, gray selection states and recognizable application icons.

<kbd>Alt</kbd> + <kbd>Space</kbd> opens the application launcher. The same aesthetic extends to power, audio, networking and hardware-status menus.

</td>
</tr>
</table>

### The file manager

<div align="center">

<img src="screenshots/thunar.webp" alt="Transparent Thunar file manager with gray Papirus folder icons over the mountain wallpaper" width="100%">

<sub>THUNAR &nbsp; — &nbsp; 80% OPACITY · GRAY ICONS · SENTRY GTK</sub>

</div>

A restrained file browser with a translucent charcoal surface, gray selection highlights and monochrome Papirus folder icons. It keeps the wallpaper visible without sacrificing legibility.

### NowPlaying

<div align="center">

<img src="screenshots/nowplaying.webp" alt="Early Sentry NowPlaying terminal controller showing Killer Queen by Queen" width="85%">

<sub>NOW PLAYING &nbsp; — &nbsp; EARLY DEVELOPMENT SCREENSHOT (V1); THE CURRENT V2.2 INTERFACE REMOVES THE COLOR TOGGLE AND USES FULL-COLOR ARTWORK</sub>

</div>

Sentry's own lightweight Spotify controller runs inside Alacritty, pairing the desktop's charcoal interface with full-color album covers. It connects to the existing Spotify client over MPRIS, so no API tokens or second streaming client are needed.

<kbd>Alt</kbd> + <kbd>P</kbd> opens NowPlaying. The current version includes asynchronous playback commands, a live progress bar and player volume, true-color terminal album art, and optional native Kitty graphics.

| Control | Key |
| :--- | :--- |
| Play / pause | <kbd>Space</kbd> |
| Previous / next track | <kbd>←</kbd> / <kbd>→</kbd> |
| Raise / lower Spotify volume by 5 percentage points | <kbd>↑</kbd> / <kbd>↓</kbd> |
| Quit (keeps Spotify playing) | <kbd>Q</kbd> |

The [source](local/bin/nowplaying) and [standalone installation guide](docs/nowplaying.md) are included in this repository.

### The details

| | |
| :--- | :--- |
| **Desktop** | Dwindle tiling, floating windows, dual displays and ten clickable workspaces. |
| **Waybar** | Compact monochrome modules, a 24-hour clock with live seconds, notifications, media controls, battery and system tray. |
| **System controls** | Rofi-based power menu, performance profiles, network selection and audio-output switching. Caffeine keeps the system awake on demand. |
| **Hardware monitoring** | CPU and GPU utilization, RAM usage, temperatures and fan speeds in one status menu; right-click to open btop. |
| **Media controller** | Sentry NowPlaying v2.2 with color album covers, progress, playback and volume controls. |
| **Terminal** | Alacritty at 80% opacity, Fish and a Powerline-style Starship prompt with success and failure indicators. Custom Fastfetch layout and monochrome btop. |
| **Workflow** | Neovim / LazyVim with a Zen dashboard, Thunar with a dark GTK theme, and keyboard-driven access to development and media tools. |
| **Wallpaper** | A shuffled slideshow from `~/Pictures/Wallpapers`, changing every ten minutes or on demand. |
| **Session** | Hyprlock, SwayNC notifications and screenshot capture through Grim, Slurp and Swappy. |

---

## Stack

| Layer | Tool | Configuration |
| :--- | :--- | :--- |
| Distribution | CachyOS | Arch-based |
| Compositor | Hyprland (Lua) | [hypr/](config/hypr/) |
| Status bar | Waybar | [waybar/](config/waybar/) |
| Launcher | Rofi | [rofi/](config/rofi/) |
| Terminal | Alacritty | [alacritty/](config/alacritty/) |
| Media controller | Sentry NowPlaying | [nowplaying](local/bin/nowplaying) |
| Shell | Fish | [fish/](config/fish/) |
| Prompt | Starship | [starship.toml](config/starship.toml) |
| Editor | Neovim / LazyVim | [nvim/](config/nvim/) |
| File manager | Thunar | [Thunar/](config/Thunar/) |
| GTK theme | Sentry | [Sentry/](local/share/themes/Sentry/) |
| Icons | Papirus-Dark, gray folders | [GTK settings](config/gtk-3.0/settings.ini) |
| System information | Fastfetch | [fastfetch/](config/fastfetch/) |
| System monitor | btop | [btop/](config/btop/) |
| Network menu | NetworkManager dmenu | [networkmanager-dmenu/](config/networkmanager-dmenu/) |
| Notifications | SwayNC | Waybar integration |
| Lock screen | Hyprlock | [hyprlock.conf](config/hypr/hyprlock.conf) |
| Wallpaper engine | Swaybg | [Slideshow script](config/hypr/scripts/wallpaper-slideshow.sh) |
| Login manager | GDM | Configured separately |
| Typography | JetBrainsMono Nerd Font | Shared across the desktop |

## Palette

<div align="center">

![Night](https://img.shields.io/badge/191919-191919?style=for-the-badge)
![Charcoal](https://img.shields.io/badge/222222-222222?style=for-the-badge)
![Surface](https://img.shields.io/badge/292929-292929?style=for-the-badge)
![Selection](https://img.shields.io/badge/444444-444444?style=for-the-badge)
![Border](https://img.shields.io/badge/555555-555555?style=for-the-badge)
![Muted](https://img.shields.io/badge/999999-999999?style=for-the-badge)
![Text](https://img.shields.io/badge/cccccc-CCCCCC?style=for-the-badge)
![Highlight](https://img.shields.io/badge/eeeeee-EEEEEE?style=for-the-badge)

</div>

| Color | Hex | Purpose |
| :--- | :--- | :--- |
| Night | `#191919` | Deep background |
| Charcoal | `#222222` | Panels and menus |
| Surface | `#292929` | Secondary surfaces |
| Ash | `#444444` | Selected elements |
| Graphite | `#555555` | Borders |
| Silver | `#999999` | Secondary text |
| Mist | `#CCCCCC` | Primary text |
| Frost | `#EEEEEE` | Highlights |

---

## Keybindings

The desktop is driven by **Alt** for everyday actions and **Super** for workspace navigation.

| Desktop & applications | Shortcut | Window & session | Shortcut |
| :--- | :--- | :--- | :--- |
| Application launcher | <kbd>Alt</kbd> + <kbd>Space</kbd> | Close window | <kbd>Alt</kbd> + <kbd>Q</kbd> |
| Terminal | <kbd>Alt</kbd> + <kbd>T</kbd> | Toggle floating | <kbd>Alt</kbd> + <kbd>V</kbd> |
| Thunar | <kbd>Alt</kbd> + <kbd>E</kbd> | Maximize | <kbd>Alt</kbd> + <kbd>M</kbd> |
| Zen Browser | <kbd>Alt</kbd> + <kbd>B</kbd> | Change split orientation | <kbd>Alt</kbd> + <kbd>Z</kbd> |
| ChatGPT | <kbd>Alt</kbd> + <kbd>C</kbd> | Toggle Waybar | <kbd>Alt</kbd> + <kbd>H</kbd> |
| Codex | <kbd>Alt</kbd> + <kbd>Shift</kbd> + <kbd>C</kbd> | Next wallpaper | <kbd>Alt</kbd> + <kbd>N</kbd> |
| Spotify | <kbd>Alt</kbd> + <kbd>S</kbd> | Switch workspace | <kbd>Super</kbd> + <kbd>1–0</kbd> |
| Sigye | <kbd>Alt</kbd> + <kbd>K</kbd> | Move window to workspace | <kbd>Super</kbd> + <kbd>Shift</kbd> + <kbd>1–0</kbd> |
| NowPlaying | <kbd>Alt</kbd> + <kbd>P</kbd> | — | — |

| Screenshots | Shortcut |
| :--- | :--- |
| Select region and edit | <kbd>Alt</kbd> + <kbd>Shift</kbd> + <kbd>S</kbd> |
| Copy screenshot to clipboard | <kbd>Print</kbd> |
| Save screenshot | <kbd>Shift</kbd> + <kbd>Print</kbd> |

All bindings live in [hyprland.lua](config/hypr/hyprland.lua). Create `~/Pictures/Screenshots` if using the save shortcut on a fresh installation.

## Repository layout

```text
sentry-dotfiles/
├── config/
│   ├── hypr/             # Compositor, lock screen, wallpaper script
│   ├── waybar/           # Status bar and custom control scripts
│   ├── rofi/             # Launcher and menu theme
│   ├── alacritty/        # Transparent terminal
│   ├── fish/             # Shell and greeting
│   ├── starship.toml     # Monochrome prompt
│   ├── fastfetch/        # System information and artwork
│   ├── btop/             # System monitor and theme
│   ├── nvim/             # LazyVim configuration
│   ├── Thunar/           # File manager
│   ├── gtk-3.0/          # GTK preferences
│   └── networkmanager-dmenu/
├── local/bin/            # Sentry NowPlaying executable
├── local/share/themes/   # Custom Sentry GTK theme
├── docs/                 # Standalone application guides
├── tests/                # NowPlaying tests
├── wallpapers/           # Slideshow collection
├── screenshots/          # Desktop showcase
├── packages.txt          # Curated dependencies
├── packages-explicit.txt # Original explicit package list
├── packages-foreign.txt  # Foreign / AUR packages
├── monitors.txt          # Original display configuration
└── install.sh            # Restoration script
```

---

## Restore

> [!IMPORTANT]
> These are personal dotfiles, not a universal installer. The saved configuration targets CachyOS and the Lua-based Hyprland 0.57.2 configuration interface. Review paths, monitor settings and hardware scripts before using it on a different machine.

### 1. Clone

Authenticate with an authorized GitHub account using SSH, then run:

```bash
git clone git@github.com:bhavyaa-006/sentry-dotfiles.git
cd sentry-dotfiles
```

### 2. Review

- Inspect [install.sh](install.sh) and the curated [package list](packages.txt).
- Check the existing `require("hyprland-gui")` module, display names, refresh rates and absolute `/home/sentry` paths.
- Inspect the Waybar scripts for NVIDIA and Dell-specific fan monitoring.

### 3. Restore

```bash
bash install.sh
```

The script prompts for confirmation, backs up existing configuration under `~/.local/state/sentry-backups/<timestamp>/`, offers to install available repository packages, then merges the saved configuration, theme and wallpaper files and installs NowPlaying to `~/.local/bin/nowplaying`. It does not automatically reboot or reload the compositor.

Install any missing AUR packages or optional applications separately. The original [explicit](packages-explicit.txt) and [foreign](packages-foreign.txt) package lists are references, not mandatory installation manifests.

### 4. Personalize

Use your own wallpapers in `~/Pictures/Wallpapers`, adjust display settings, and configure any missing applications or services. Existing GDM system settings, SSH credentials, application data and system-level icon modifications are not automatically restored. The Fastfetch artwork path and scoped hardware scripts may need adjustments.

## Original hardware

| Component | Specification |
| :--- | :--- |
| Laptop | Dell G15 5511 |
| CPU | Intel Core i5-11260H |
| GPU | NVIDIA GeForce RTX 3050 Laptop + Intel UHD Graphics |
| Memory | 16 GB |
| External display | 1920 × 1080 · 180 Hz |
| Internal display | 1920 × 1080 · 120 Hz |

The external display sits on the left and the laptop display on the right at scale 1. Fan RPM and temperature readings depend on the drivers and sensors available on the target machine. Power profiles depend on platform/firmware support and do not guarantee a particular fan speed.

## Acknowledgments

- [HANCORE-linux/waybar-themes](https://github.com/HANCORE-linux/waybar-themes/tree/main/config/V2.1c) — the original Waybar layout inspiration.
- The Hyprland, Waybar, Rofi, Fish, Starship, Alacritty, Fastfetch, btop, Papirus and other open-source communities behind the desktop.
- Wallpaper photography from Pexels; bundled artwork and wallpapers remain subject to their respective original licenses.

This repository is a personal configuration backup. Review config files, screenshots, hardware identifiers and third-party asset permissions before sharing it publicly. No blanket license is asserted over bundled third-party material.

---

<div align="center">

**S E N T R Y**

<sub>Less color. More focus.</sub>

</div>
