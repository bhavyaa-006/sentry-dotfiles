# Sentry / Now Playing — v2.2.0

A lightweight and responsive terminal controller for your existing Spotify
desktop session, using MPRIS. No Spotify API keys or extra streaming client.

## Install or upgrade on CachyOS / Arch

From the root of the cloned Sentry dotfiles repository, run:

```fish
sudo pacman -S --needed python playerctl python-pillow
mkdir -p ~/.local/bin
install -m 755 local/bin/nowplaying ~/.local/bin/nowplaying
fish_add_path ~/.local/bin
nowplaying
```

This safely replaces only the previous `nowplaying` executable. Check the installed version with `~/.local/bin/nowplaying --version`; it must report `Sentry NowPlaying 2.2.0`. If typing `nowplaying` still launches another version, inspect `type -a nowplaying` and launch the installed file using its full path.

## Album artwork

Alacritty: the default true-color RGB half-block mode draws two separately
colored pixels per terminal cell. The artwork always uses full color.
Use a larger terminal window or a smaller font for more detail.

Kitty: for photographic-quality artwork, the native graphics protocol displays
a real PNG rather than approximating it with text. Kitty can coexist with
Alacritty and you can use it only for this app:

```fish
sudo pacman -S --needed kitty
kitty --class sentry-nowplaying ~/.local/bin/nowplaying
```

The app detects Kitty (and Ghostty) automatically outside tmux.
Force symbol mode with `nowplaying --graphics blocks`.
`--graphics kitty` requires a compatible terminal; don't use this flag in Alacritty.

## Controls

| Key | Action |
| --- | --- |
| Space | Play/pause |
| Left or B | Previous |
| Right or N | Next |
| Up arrow | Increase player volume by 5 percentage points |
| Down arrow | Decrease player volume by 5 percentage points |
| Q or Ctrl+C | Quit without stopping Spotify |

`nowplaying --no-art` avoids image fetching entirely.
`nowplaying --player NAME` selects an alternative MPRIS player.
List available players with `playerctl -l`.

The current Spotify volume is shown next to playback status. The volume keys
control Spotify through MPRIS, not the whole system output volume.

Metadata polling, media commands, and cover fetching run in separate background
workers. The interface checks keys every 60 ms when the terminal is writable;
actual Spotify response times depend on MPRIS. Only changed terminal segments
are redrawn, avoiding full-screen flickering. Covers are cached in memory; no
artwork files are written to disk.

## Optional Hyprland and Waybar integration

Launch a dedicated Alacritty window:

```fish
alacritty --class sentry-nowplaying -e ~/.local/bin/nowplaying
```

The included Hyprland Lua configuration already binds Alt+P. If you prefer native-image Kitty mode, replace that existing binding (do not add a duplicate):

```lua
hl.bind("ALT + P", hl.dsp.exec_cmd("kitty --class sentry-nowplaying ~/.local/bin/nowplaying"))
```

Reload with `hyprctl reload`.

If desired, merge into your existing Waybar MPRIS module:

```json
"on-click": "alacritty --class sentry-nowplaying -e ~/.local/bin/nowplaying"
```

The repository's main restoration script already installs NowPlaying and configures Alt+P in the supplied Hyprland Lua config. The standalone installation commands above only install the executable.

## Troubleshooting

- If Spotify is missing, open the desktop app and run `playerctl -l`.
- If the cover is missing, check network connectivity. The controller keeps
  working independently of artwork loading.
- For a highly detailed, non-pixelated cover, use Kitty rather than Alacritty.
- If commands are slow, test `time playerctl -p spotify play-pause` in a
  separate terminal to check whether Spotify's MPRIS interface itself is slow.

## Tests

```bash
python3 -m unittest discover -s tests -v
```

The tests cover metadata, media keys, true-color RGB rendering, native-image
encoding, incremental rendering and delayed player operations. Actual Spotify,
Alacritty, and Kitty sessions must still be verified on the target machine.
