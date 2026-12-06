# Xenotrek Sway Config

A compact black-and-red Sway setup with hard corners, pixel borders, tight gaps, floating application slots, and a minimal top bar.

![Xenotrek Sway layout](assets/sway-layout.png)

The screenshot above is a real 1920×1080 capture from this configuration running in an isolated headless Sway session. The three terminal windows stand in for the configured browser, terminal, and lower-right utility slots.

## Layout

The config is designed around a 1920×1080 display:

- 22 px top bar with red workspace and status styling
- 4 px inner gaps and 8 px outer gaps
- 2 px pixel borders with a black / dark-red / bright-red palette
- browsers in a 680×1020 floating column at `190,30`
- terminals and editors in an 840×495 upper-right slot at `882,30`
- file managers and utility apps in an 840×480 lower-right slot at `882,537`
- centered floating dialogs for settings, media controls, and picture-in-picture windows

## Files

```text
config                 Main Sway configuration
scripts/autostart.sh   Session startup for notifications, clipboard, and stat daemons
assets/sway-layout.png README screenshot
```

## Install

Back up an existing Sway configuration, then install the files:

```sh
mkdir -p ~/.config/sway/scripts
cp config ~/.config/sway/config
cp scripts/autostart.sh ~/.config/sway/scripts/autostart.sh
chmod +x ~/.config/sway/scripts/autostart.sh
```

Reload Sway with `Mod4+Shift+r` after installation.

## Dependencies

The base config expects Sway and a Wayland desktop. The complete setup also references:

- `konsole`, `firefox`, `vivaldi`, `tor-browser`, `opera`, and `chromium`
- `wofi`, `swaylock`, `swaynag`, `grim`, `slurp`, `wl-clipboard`, and `cliphist`
- `swayidle`, `i3status`, `mako`, `eww`, `nwg-dock`, and `nwggrid`
- `kitty`, `foot`, `alacritty`, `thunar`, and `pavucontrol` for the floating rules
- `wpctl` and `brightnessctl` for media and brightness keys

Some entries are optional: remove or adjust the related `exec`, keybinding, or `for_window` lines if a referenced program is not installed.

## Key bindings

`Mod4+Return` opens a terminal, `Mod4+d` opens the application launcher, `Mod4+f` toggles fullscreen, `Mod4+Shift+Space` toggles floating mode, and `Mod4+r` enters resize mode. Workspace switching uses `Mod4+1` through `Mod4+0`; directional focus and move bindings are available with the arrow keys or `h/j/k/l`.

Screenshots use `Print` for the full output and `Mod4+Print` for a selected region.
