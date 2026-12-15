# ALRRRIGGGGTTT!!! MR. HYPRLAND!!

so I cooked up a modular Hyprland config in pure Lua (`hyprland.lua` + `configs/`), went full ULTRAKILL blood-red and pitch-black because red makes the PC run faster (trust), and split everything into separate files so my config doesn't explode like a C4 on a golf cart.

## Peeeewop

Look at the top of his monitor!! Took a bit of yelling at Lua syntax and `hyprctl configerrors`, but the borders, keybinds, brightness/volume keys, clipboard history, and `swww` wallpaper all actually work now.

*(drop a screenshot of your rice right here once you take one)*

## WHAT YOU NEED FIRST (system & pre-install requirements)

- **OS:** Arch Linux (or any Arch-based distro on Wayland—if you're on Windows, why are you even here, get out of the lobby)
- **Hyprland:** Needs a recent Hyprland version that supports the Lua config API (`0.57+` / Lua stubs in `/usr/share/hypr/stubs/`)
- **Nerd Font:** Install a Nerd Font (`ttf-jetbrains-mono-nerd` or similar) or your Waybar and Rofi icons will turn into mystery boxes

Grab all the packages this config calls before you run it, otherwise half your keybinds will do literally nothing:

```bash
sudo pacman -S --needed hyprland kitty waybar swww dunst rofi-wayland brightnessctl wireplumber grim slurp wl-clipboard cliphist hyprpicker hyprlock nautilus firefox pavucontrol blueman network-manager-applet
```

## SO YOU WANNA USE THIS EH

Warning: Don’t blindly yeet these dots over your existing setup unless you know what you're doing. Back up your old `~/.config/hypr` first. Use at your own risk!

If you don't have `~/.config/hypr` yet (peasant) or wanna save your current config before we blow it up:

```bash
mv ~/.config/hypr ~/.config/hypr.bak 2>/dev/null || true
```

Clone the repo straight into `~/.config/hypr`:

```bash
git clone [https://github.com/Butter-restart/hyprland-lua-config.git](https://github.com/Butter-restart/hyprland-lua-config.git) ~/.config/hypr
```

Drop your wallpaper at `/home/nigle/Pictures/wallpaper/wallpaper.jpg` (or swap the path in `~/.config/hypr/configs/autostart.lua` so it's not looking for my folder like an idiot), then reload Hyprland:

```bash
hyprctl reload
```

## HOW IT'S SPLIT UP

- `hyprland.lua` — the mastermind; sets default apps (`kitty`, `rofi`, `firefox`, `nautilus`) and loads all the modules
- `configs/colors.lua` — the ULTRAKILL blood-red and black RGBA palette
- `configs/look_and_feel.lua` — gaps, rounding, blur, shadows, smooth animations, and red active borders
- `configs/monitors.lua` — monitor scaling (`1` by default) and cursor behavior
- `configs/input.lua` — general layout and visual overrides
- `configs/keybinds.lua` — `SUPER` shortcuts, workspaces `1-10`, scratchpad (`SUPER + S`), brightness/volume keys, and focuslock (`SUPER + SHIFT + X`)
- `configs/autostart.lua` — spawns `waybar`, `dunst`, `cliphist`, and `swww-daemon` + wallpaper on startup
- `configs/rules.lua` — window rules and XWayland drag fixes

## notes / things to keep in mind

- `configs/autostart.lua` has `/home/nigle/Pictures/wallpaper/wallpaper.jpg` hardcoded right now—change `nigle` to your actual username or `swww` will just sit there staring at a blank screen.
- `configs/monitors.lua` defaults to `scale = 1` (`preferred` mode). Run `hyprctl monitors` if you need to change your display name (`eDP-1`, `HDMI-A-1`, etc.) or refresh rate.
- Essential binds so you don't get soft-locked in your own desktop: `SUPER + Q` opens Kitty, `SUPER + R` opens Rofi, `SUPER + C` closes the active window, and `SUPER + M` exits Hyprland.
- Do NOT press `SUPER + SHIFT + X` unless you mean it—that's focuslock, it disables your other keybinds until you press `SUPER + SHIFT + X` again.
- If you edit a `.lua` file and break everything, run `hyprctl configerrors` in Kitty and it'll snitch on the exact line you messed up.
