# ALRRRIGGGGTTT!!!

Blood-red. Pitch-black. Pure Lua. A desktop that looks like it crawled out of a cursed VHS tape at 3 AM. Your screen rips itself apart when you switch workspaces, your bar has a nervous twitch, and a little red gremlin lives here now, rent free. Nobody invited him. He will not leave.

## Peeeewop (aka what crimes were committed)

- **Glitch effects:** RGB-split screen flash on workspace switches, window open/close/move, launcher and notifications
- **Rotating red-to-amber borders** and bouncy, snappy animations
- **Waybar** with a live Cava sound visualiser, now playing, and text that freaks out when you hover it
- **Bit**, the desktop pet. Left-click him and he glitches. Right-click and he's GONE
- **Themed everything:** Rofi, Dunst, Kitty, Hyprlock and a power menu that asks before it nukes your session

> **HOLD UP:** hit `Super + G` to turn of the glitchin. It comes back after a reload, so to kill it for good, delete the `load_module("configs.glitch", false)` line in `hyprland.lua`.

## FEED THE BEAST

- **OS:** Arch Linux (or Arch-based)
- **Hyprland:** new enough for the Lua config
- Anddddd everything below,

```bash
sudo pacman -S --needed hyprland hypridle hyprlock hyprpicker kitty waybar rofi dunst libnotify awww \
  grim slurp wl-clipboard cliphist brightnessctl playerctl wireplumber cava nautilus firefox \
  pavucontrol blueman network-manager-applet ttf-jetbrains-mono-nerd papirus-icon-theme \
  python-gobject python-cairo gtk3 gtk-layer-shell
```

## LETS GET ER GOOOINNNN 

**Warning:** don't blindly yeet these over your setup. This backs up your whole `~/.config` first, because future you is gonna come crawling back

```bash
cp -a ~/.config ~/.config.bak
mv ~/.config/hypr ~/.config/hypr.old 2>/dev/null || true
git clone https://github.com/Butter-restart/hyprland-lua-config.git ~/.config/hypr
cp -r ~/.config/hypr/extras/. ~/.config/
```

The `extras/` folder holds Waybar, Rofi, Dunst and Kitty. It **overwrites** files with the same names.

### Stop living in MY house

Some files point at MY home folder. You're not me. Tragic, I know. Swap in yours:

```bash
grep -rl '/home/nigle' ~/.config/hypr ~/.config/waybar | xargs -r sed -i "s|/home/nigle|$HOME|g"
```

Then drop a wallpaper at `~/Pictures/wallpaper/wallpaper.jpg`, log out, and log back in. If it works, you're a genius. If it doesn't, idk trouble shoot it yourself

## Keybinds

| Keys | What happens |
|---|---|
| `Super + Q` | Terminal |
| `Super + E` | Files |
| `Super + B` | Browser |
| `Super + R` | Launcher |
| `Super + C` | Close window |
| `Super + L` | Lock |
| `Super + Escape` | Power menu |
| `Super + Shift + E` | Exit Hyprland |
| `Super + G` | Glitch flash on/off |
| `Super + V` | Float window |
| `Super + Alt + V` | Clipboard history |
| `Super + F` / `Super + Shift + F` | Fullscreen / maximize |
| `Super + J` | Rotate master layout |
| `Super + M` | Swap with master |
| `Super + 1`–`0` | Switch workspace (add `Shift` to move a window) |
| `Super + S` / `Super + Shift + S` | Scratchpad / send to scratchpad |
| `Super + Shift + X` | Focus lock |
| `Print` / `Shift + Print` | Screenshot area / full screen |
| `Super + Shift + C` | Color picker |

## WHEN (not if) IT BLOWS UP

- Run `hyprctl configerrors` and READ IT. With your eyes.
- Bar gone? Run `waybar` in a terminal. It folds instantly and snitches on itself.
- Gremlin escaped? Summon him with `python3 ~/.config/hypr/scripts/glitchpet.py`.
- Battery dying a slow, dramatic death? That's the spinning border. Delete the `borderangle` line in `configs/glitch.lua`.

*(ss coming soon, I SWEAR)*

Use at your own risk. If your PC starts tweakin, that's a feature.
