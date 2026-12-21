# SENTRY

A minimal monochrome CachyOS and Hyprland rice.

## Design

- Charcoal backgrounds
- Grayscale accents
- JetBrainsMono Nerd Font
- Transparent terminal and file manager
- Minimal Powerline shell prompt
- Random wallpaper slideshow
- Custom hardware monitoring

## Desktop stack

| Component | Application |
|---|---|
| Distribution | CachyOS |
| Compositor | Hyprland |
| Login manager | GDM |
| Status bar | Waybar |
| Terminal | Alacritty |
| Shell | Fish |
| Prompt | Starship |
| Launcher | Rofi |
| File manager | Thunar |
| Editor | Neovim / LazyVim |
| Notifications | SwayNC |
| Lock screen | Hyprlock |
| Wallpaper | Swaybg |
| System information | Fastfetch |
| System monitor | btop |
| Icons | Papirus-Dark, grey folders |
| GTK theme | Sentry |

## Color palette

| Role | Hex |
|---|---|
| Dark background | #191919 |
| Background | #222222 |
| Surface | #292929 |
| Selection | #444444 |
| Border | #555555 |
| Secondary text | #999999 |
| Primary text | #cccccc |
| Highlight | #eeeeee |

## Keybindings

| Shortcut | Action |
|---|---|
| Alt + Space | Application launcher |
| Alt + T | Terminal |
| Alt + E | File manager |
| Alt + Q | Close window |
| Alt + V | Toggle floating |
| Alt + M | Maximize |
| Alt + B | Zen browser |
| Alt + C | ChatGPT |
| Alt + Shift + C | Codex |
| Alt + K | Sigye clock |
| Alt + H | Toggle Waybar |
| Alt + S | Spotify |
| Alt + Shift + S | Area screenshot |
| Alt + N | Next wallpaper |
| Alt + Z | Toggle split orientation |
| Print | Screenshot to clipboard |
| Shift + Print | Save screenshot |

## Installation

Clone this repository using SSH and enter its directory.

Run:

    bash install.sh

The installer backs up existing configuration files before restoring
the rice. Dependency installation is optional.

## Hardware compatibility

Originally configured for a Dell G15 laptop with Intel graphics,
an NVIDIA RTX 3050 Laptop GPU and two 1080p displays.

Monitor names, refresh rates, GPU monitoring and fan sensors
may require changes on other machines.

Review config/hypr/hyprland.lua and Waybar scripts before use.

## Package lists

- packages.txt: curated desktop dependencies
- packages-explicit.txt: original explicitly installed packages
- packages-foreign.txt: original foreign and AUR packages

Optional applications such as Zen, Spotify, Sigye, Codex and ChatGPT
may require separate installation.

## Manual restoration

GDM system settings, SSH keys, authentication credentials,
system services, global icon recoloring and application data
are intentionally not restored automatically.

Fastfetch image paths and hardware-specific scripts may require
manual adjustment.

## Screenshots

Desktop screenshots can be added to the screenshots directory.

## Privacy

This repository is intended to contain desktop configuration only.
Review all files for secrets and personal information before publishing.

Wallpaper images remain subject to their original licenses.
