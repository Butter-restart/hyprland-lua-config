# AIGHHHHTTTTT!!! MR. HYPRLAND!!

so I cooked up a "modular" Hyprland config in pure Lua (`hyprland.lua` + `configs/`), went full ULTRAKILL blood-red and pitch-black because red makes the PC run faster (trust), and split everything into separate files so my config doesn't explode like a C4 on a golf cart.

## Peeeewop

Look at the top of his monitor!! Took a bit of yelling at Lua syntax and `hyprctl configerrors`, but the borders, keybinds, brightness/volume keys, clipboard history, and `swww` wallpaper all actually work now.


## WHAT YOU NEED FIRST (system & pre-install requirements)

- **OS:** Arch Linux (or any Arch-based distro on Wayland—if you're on Windows, why are you even here)
- **Hyprland:** Needs a recent Hyprland version that supports the Lua config API (`0.57+` / Lua stubs in `/usr/share/hypr/stubs/`)
- **Nerd Font:** Install a Nerd Font (`ttf-jetbrains-mono-nerd` or similar) or your Waybar and Rofi icons will turn into mystery boxes

Grab all the packages this config calls before you run it, otherwise half your keybinds will do literally nothing:

```bash
sudo pacman -S --needed hyprland kitty waybar swww dunst rofi-wayland brightnessctl wireplumber grim slurp wl-clipboard cliphist hyprpicker hyprlock nautilus firefox pavucontrol blueman network-manager-applet
```

## INSTALLL BD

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
```Conversation with Gemini

The error banner on your screen points to three exact issues in your Lua configs: autostart.lua calls a nonexistent load_module function on line 29, hl.focus(...) only accepts "left", "right", "up", or "down" (not "next" or "prev"), and line 33 of keybinds.lua passes a non-dispatcher / nil value to hl.bind(...) instead of a dispatcher like hl.dsp.window.close() or a Lua function.
Fix autostart.lua and keybinds.lua
1
Remove load_module From configs/autostart.lua
1 min

Open ~/.config/hypr/configs/autostart.lua (around line 29) and remove or replace any load_module(...) call with standard Lua require(...) or hl.exec_cmd(...).
Bash

nl -ba ~/.config/hypr/configs/autostart.lua | sed -n '20,35p'

Replace the offending line (or rewrite autostart.lua cleanly with hl.exec_cmd(...) for your bar/wallpaper/clipboard helpers):
Bash

cat << 'EOF' > ~/.config/hypr/configs/autostart.lua
hl.exec_cmd("waybar")
hl.exec_cmd("swww-daemon")
hl.exec_cmd("dunst")
hl.exec_cmd("wl-paste --type text --watch cliphist store")
EOF

Verification: Running hyprctl reload && hyprctl configerrors no longer shows attempt to call a nil value (global 'load_module').
2
Fix hl.focus Directions and hl.bind Dispatchers in configs/keybinds.lua
1 min

Inspect lines 25–40 of ~/.config/hypr/configs/keybinds.lua to see where "next", "prev", and line 33's hl.bind sit.
Bash

nl -ba ~/.config/hypr/configs/keybinds.lua | sed -n '25,40p'

Change any hl.focus("next") / hl.focus("prev") calls to "left", "right", "up", or "down", and ensure every hl.bind(...) receives a valid dispatcher such as hl.dsp.window.close() or function() ... end:
Lua

hl.bind("SUPER + C", hl.dsp.window.close())
hl.bind("SUPER + left", hl.focus("left"))
hl.bind("SUPER + right", hl.focus("right"))
hl.bind("SUPER + up", hl.focus("up"))
hl.bind("SUPER + down", hl.focus("down"))

Verification: Run hyprctl reload && hyprctl configerrors — the errors on keybinds.lua line 33 and the invalid hl.focus directions disappear.
3
Check Any Remaining Error Beyond (1 more...)
30 sec

The banner ends with (1 more...), so check the full output of hyprctl configerrors after reloading to catch that last item.
Bash

hyprctl reload
hyprctl configerrors

Verification: hyprctl configerrors prints nothing (zero remaining errors) and the red error banner disappears from your screen.
Helpful Video Guides

    Debugging Hyprland Config Errors with hyprctl configerrors

    Hyprland Keybinds & Dispatchers Setup Guide

how do I upload my config files to github so you can see them better

Push your ~/.config/hypr folder (and any related config folders) to a GitHub repository under your Butter-restart account using git in the terminal—or paste the specific files directly into chat if you prefer not to create a repo.
1. Create a Repository and Push ~/.config/hypr via Git
1
Create a New Repository on GitHub
1 min

Sign in to GitHub (Butter-restart), create a new repository (for example hyprland-lua-config), and copy its HTTPS or SSH remote URL.
Verification: GitHub displays the empty repository page with a clone URL like [https://github.com/Butter-restart/hyprland-lua-config.git](https://github.com/Butter-restart/hyprland-lua-config.git).
2
Initialize Git and Commit Your Hyprland Configs
1 min

Open Kitty and initialize a Git repository inside ~/.config/hypr, then stage and commit your files.
Bash

cd ~/.config/hypr
git init -b main
git config user.name "Butter-restart"
git config user.email "your-github-email@example.com"
git add .
git commit -m "Add modular Hyprland Lua configs"

Verification: git status reports nothing to commit, working tree clean on branch main.
3
Connect the Remote and Push
1 min

Add your GitHub repository as origin and push your main branch (if prompted for a password over HTTPS, use a GitHub Personal Access Token or switch to SSH keys).
Bash

git remote add origin https://github.com/Butter-restart/hyprland-lua-config.git
git push -u origin main

Verification: Refreshing your GitHub repository page in the browser shows hyprland.lua and configs/.
2. Alternative: Dump Your Config Files Directly in Terminal

If you want to paste the exact contents straight into chat without setting up a repo or token right now, print the files with line numbers:
Bash

head -n 200 ~/.config/hypr/hyprland.lua ~/.config/hypr/configs/*.lua

    Verification: Your terminal prints each file path followed by its exact lines so you can copy-paste them cleanly.

Helpful Video Guides

    Git & GitHub Crash Course: Init, Commit, Push Existing Project

    Setting Up GitHub SSH Keys on Linux (Arch)

[nigle@archlinux hypr]$ cd ~/.config/hypr

git init -b main

git config user.name "Butter-restart"

git config user.email nihalnoushad262@gmail.com

git add .

git commit -m "Add modular Hyprland Lua configs"

warning: re-init: ignored --initial-branch=main

Reinitialized existing Git repository in /home/nigle/.config/hypr/.git/

On branch main

nothing to commit, working tree clean

[nigle@archlinux hypr]$ git remote add origin https://github.com/Butter-restart/hyprland-lua-config.git

git push -u origin main

error: remote origin already exists.

remote: Repository not found.

fatal: repository 'https://github.com/Butter-restart/hyprland-lua-config.git/' not found

[nigle@archlinux hypr]$ ^C

[nigle@archlinux hypr]$

git push failed because the repository [https://github.com/Butter-restart/hyprland-lua-config.git](https://github.com/Butter-restart/hyprland-lua-config.git) hasn't been created on GitHub yet (Repository not found), and origin was already set earlier (remote origin already exists). Also note that ~/.config/hypr was already a Git repo (Reinitialized existing Git repository), which is why git commit said nothing to commit, working tree clean.
Fix the Remote and Push to GitHub
1
Create the Repository on GitHub
1 min

Go to [https://github.com/new](https://github.com/new) while signed in as Butter-restart, name the repository hyprland-lua-config (keep it empty—do not initialize with a README or .gitignore), and click Create repository.
Verification: GitHub opens the repository setup page showing [https://github.com/Butter-restart/hyprland-lua-config.git](https://github.com/Butter-restart/hyprland-lua-config.git).
2
Update the Existing origin Remote URL
20 sec

Since origin already exists from a previous attempt, use git remote set-url instead of git remote add.
Bash

git remote set-url origin https://github.com/Butter-restart/hyprland-lua-config.git
git remote -v

Verification: git remote -v displays origin pointing to [https://github.com/Butter-restart/hyprland-lua-config.git](https://github.com/Butter-restart/hyprland-lua-config.git) for both fetch and push.
3
Push Your Committed Configs to main
1 min

Ensure your files are staged/committed and push main to GitHub (if Git prompts for credentials, enter your GitHub username and a Personal Access Token rather than your account password).
Bash

git status
git push -u origin main

Verification: The push completes without Repository not found and refreshing [https://github.com/Butter-restart/hyprland-lua-config](https://github.com/Butter-restart/hyprland-lua-config) shows hyprland.lua and configs/.
Helpful Video Guides

    Fixing remote origin already exists & Pushing to GitHub

    Creating a GitHub Repository & Pushing Existing Code

https://github.com/Butter-restart/hyprland-lua-config

I wasn't able to access that GitHub repository directly. If you still want an answer based on the repository you shared, you can paste the contents of your Lua config files here (or the output of hyprctl configerrors), and I'll help debug and fix them based on that.
Paste Your Config Files Directly in Terminal

If you want to grab everything cleanly without leaving your terminal, print your Lua files and current errors in one go:
Bash

hyprctl configerrors
head -n 200 ~/.config/hypr/hyprland.lua ~/.config/hypr/configs/*.lua

    Verification: Your terminal prints the exact lines and error messages so you can copy and paste them directly into this chat.

Helpful Video Guides

    Debugging Hyprland Config Errors with hyprctl configerrors

    Hyprland Configuration Setup & Keybinds Troubleshooting

is there anyway for you to view it

GitHub blocks direct page scraping on repository pages, or the repository is set to Private (which returns a fetch error without a login). If the repository is public, I can read the direct raw.githubusercontent.com file links once you give me the exact file paths—or you can copy all your files to the clipboard in a single terminal command and paste them here.
1. Copy All Config Files to Your Clipboard in One Command

Since you already have wl-clipboard (wl-copy) installed, pipe all your Lua files and current errors directly to your clipboard and press Ctrl + V in this chat:
Bash

{ hyprctl configerrors; head -n 200 ~/.config/hypr/hyprland.lua ~/.config/hypr/configs/*.lua; } | wl-copy

    Verification: Pressing Ctrl + V in the chat box pastes every file header, line of code, and error message at once.

2. Alternatively: Share Direct Raw GitHub Links (Public Repos Only)

If [https://github.com/Butter-restart/hyprland-lua-config](https://github.com/Butter-restart/hyprland-lua-config) is set to Public (check Settings > General > Danger Zone > Change repository visibility on GitHub), paste the direct raw.githubusercontent.com URLs for each file on branch main:

    [https://raw.githubusercontent.com/Butter-restart/hyprland-lua-config/main/hyprland.lua](https://raw.githubusercontent.com/Butter-restart/hyprland-lua-config/main/hyprland.lua)

    [https://raw.githubusercontent.com/Butter-restart/hyprland-lua-config/main/configs/colors.lua](https://raw.githubusercontent.com/Butter-restart/hyprland-lua-config/main/configs/colors.lua)

    [https://raw.githubusercontent.com/Butter-restart/hyprland-lua-config/main/configs/look_and_feel.lua](https://raw.githubusercontent.com/Butter-restart/hyprland-lua-config/main/configs/look_and_feel.lua)

    [https://raw.githubusercontent.com/Butter-restart/hyprland-lua-config/main/configs/keybinds.lua](https://raw.githubusercontent.com/Butter-restart/hyprland-lua-config/main/configs/keybinds.lua)

    [https://raw.githubusercontent.com/Butter-restart/hyprland-lua-config/main/configs/autostart.lua](https://raw.githubusercontent.com/Butter-restart/hyprland-lua-config/main/configs/autostart.lua)

    [https://raw.githubusercontent.com/Butter-restart/hyprland-lua-config/main/configs/monitors.lua](https://raw.githubusercontent.com/Butter-restart/hyprland-lua-config/main/configs/monitors.lua)

Helpful Video Guides

    Using wl-copy & wl-paste on Wayland / Hyprland

    Changing GitHub Repository Visibility (Private vs Public)

=[C]:-1: hl.focus: invalid direction "next" (expected left/right/up/down)

/home/nigle/.config/hypr/configs/keybinds.lua:33: hl.bind: expected a dispatcher (e.g. hl.dsp.window.close()) or a lua function

=[C]:-1: hl.focus: invalid direction "prev" (expected left/right/up/down)

/home/nigle/.config/hypr/configs/keybinds.lua:34: hl.bind: expected a dispatcher (e.g. hl.dsp.window.close()) or a lua function


==> /home/nigle/.config/hypr/hyprland.lua <==

-- Main Hyprland 0.57 Lua configuration entry point

-- Modular layout under ~/.config/hypr/configs/


local config_dir = (os.getenv("XDG_CONFIG_HOME") or (os.getenv("HOME") .. "/.config")) .. "/hypr"

package.path = package.path .. ";" .. config_dir .. "/?.lua;" .. config_dir .. "/?/init.lua"


-- Core modifier and default application definitions

mainMod = "SUPER"

terminal = "kitty"

fileManager = "nautilus"

browser = "firefox"

menu = "rofi -show drun -show-icons"

runMenu = "rofi -show run"

windowSwitcher = "rofi -show window"

screenshotCmd = "grim -g \"$(slurp)\" - | wl-copy"

fullScreenShot = "grim - | wl-copy"

colorPickerCmd = "hyprpicker -a"

lockCmd = "hyprlock"

audioMixer = "pavucontrol"

bluetoothGui = "blueman-manager"

networkGui = "nm-connection-editor"

themeManager = "nwg-look"

displayManager = "nwg-displays"


-- Helper to safely require optional or split modules

local function load_module(mod_name, required)

local ok, err = pcall(require, mod_name)

if not ok then

local msg = string.format("Failed loading '%s': %s", mod_name, tostring(err))

if hl and hl.exec_cmd then

hl.exec_cmd("notify-send -u critical 'Hyprland Lua Config Error' " .. string.format("%q", msg))

end

if required then

error(msg)

end

end

end


-- Load core configuration modules in dependency order

load_module("configs.monitors", true)

load_module("configs.autostart", true)

load_module("configs.look_and_feel", true)

load_module("configs.input", true)

load_module("configs.keybinds", true)

load_module("configs.rules", true)


==> /home/nigle/.config/hypr/configs/autostart.lua <==

hl.exec_cmd("waybar")

hl.exec_cmd("swww-daemon")

hl.exec_cmd("dunst")

hl.exec_cmd("wl-paste --type text --watch cliphist store")


==> /home/nigle/.config/hypr/configs/colors.lua <==

return {

bg = "rgba(10, 10, 12, 0.92)",

fg = "rgba(245, 245, 245, 1.0)",

accent1 = "rgba(220, 38, 38, 0.98)",

accent2 = "rgba(185, 28, 28, 0.98)",

accent3 = "rgba(239, 68, 68, 0.98)",

muted = "rgba(39, 39, 42, 0.75)",

}


==> /home/nigle/.config/hypr/configs/input.lua <==

-- Core visual settings and layouts

hl.config({

general = {

gaps_in = 5,

gaps_out = 20,

border_size = 2,

resize_on_border = false,

allow_tearing = false,

layout = "dwindle",


col = {

active_border = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },

inactive_border = "rgba(595959aa)",

},

},


decoration = {

rounding = 10,

rounding_power = 2,

active_opacity = 1.0,

inactive_opacity = 1.0,


shadow = {

enabled = true,

range = 4,

render_power = 3,

color = 0xee1a1a1a,

},


blur = {

enabled = true,

size = 3,

passes = 1,

vibrancy = 0.1696,

},

},


animations = {

enabled = true,

},


dwindle = {

preserve_split = true,

},


master = {

new_status = "master",

},


scrolling = {

fullscreen_on_one_column = true,

},


misc = {

force_default_wallpaper = -1,

disable_hyprland_logo = false,

},


layers = {

allow_new_top_layers_over_existing_fullscreen = true,

},

})


-- Bezier curves and spring

hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })

hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })

hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })

hl.curve("almostLinear", { type = "bezier", points = { { 0.5, 0.5 }, { 0.75, 1 } } })

hl.curve("quick", { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })

hl.curve("easy", { type = "spring", mass = 1, stiffness = 238.1191, damping = 24.21279333 })


-- Animation leaves

hl.animation({ leaf = "global", enabled = true, speed = 10, bezier = "default" })

hl.animation({ leaf = "border", enabled = true, speed = 5.39, bezier = "easeOutQuint" })

hl.animation({ leaf = "windows", enabled = true, speed = 4.79, spring = "easy" })

hl.animation({ leaf = "windowsIn", enabled = true, speed = 4.1, spring = "easy", style = "popin 87%" })

hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.49, bezier = "linear", style = "popin 87%" })

hl.animation({ leaf = "fadeIn", enabled = true, speed = 1.73, bezier = "almostLinear" })

hl.animation({ leaf = "fadeOut", enabled = true, speed = 1.46, bezier = "almostLinear" })

hl.animation({ leaf = "fade", enabled = true, speed = 3.03, bezier = "quick" })

hl.animation({ leaf = "layers", enabled = true, speed = 3.81, bezier = "easeOutQuint" })

hl.animation({ leaf = "layersIn", enabled = true, speed = 4, bezier = "easeOutQuint", style = "fade" })

hl.animation({ leaf = "layersOut", enabled = true, speed = 1.5, bezier = "linear", style = "fade" })

hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 1.79, bezier = "almostLinear" })

hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })

hl.animation({ leaf = "workspaces", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })

hl.animation({ leaf = "workspacesIn", enabled = true, speed = 1.21, bezier = "almostLinear", style = "fade" })

hl.animation({ leaf = "workspacesOut", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })

hl.animation({ leaf = "zoomFactor", enabled = true, speed = 7, bezier = "quick" })


==> /home/nigle/.config/hypr/configs/keybinds.lua <==

local focuslockFlag = (os.getenv("XDG_RUNTIME_DIR") or "/tmp") .. "/hypr-focuslock"

local focuslocked = io.open(focuslockFlag, "r") ~= nil

local focuslockToggle = hl.dsp.exec_cmd(

'f="' .. focuslockFlag .. '"; if [ -e "$f" ]; then rm "$f"; else touch "$f"; fi; hyprctl reload'

)


hl.bind(mainMod .. " + SHIFT + X", focuslockToggle)

hl.define_submap("focuslock", function()

hl.bind(mainMod .. " + SHIFT + X", focuslockToggle)

end)


hl.on("config.reloaded", function()

hl.dispatch(hl.dsp.submap(focuslocked and "focuslock" or "reset"))

end)



-- Application launch binds

hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal))

hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))

hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser))

hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu))


-- Window & session management

local closeWindowBind = hl.bind(mainMod .. " + C", hl.dsp.window.close())

-- closeWindowBind:set_enabled(false)


hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))

hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))

hl.bind(mainMod .. " + SHIFT + V", hl.dsp.exec_cmd("hyprctl dispatch workspaceopt allfloat"))

hl.bind(mainMod .. " + ALT + V", hl.dsp.exec_cmd("cliphist list | rofi -dmenu -p 'Clipboard' | cliphist decode | wl-copy"))

hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())

hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))

hl.bind("ALT + Tab", hl.dsp.focus({ direction = "next" }), { repeating = true })

hl.bind("ALT + SHIFT + Tab", hl.dsp.focus({ direction = "prev" }), { repeating = true })


-- Fullscreen binds (0 = true fullscreen, 1 = maximized with bar/gaps)

hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = 0 }))

hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen({ mode = 1 }))


-- Focus movement with arrow keys

hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))

hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))

hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))

hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))


-- Workspaces 1-10 (0 = workspace 10)

for i = 1, 10 do

local key = i % 10

hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))

hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))

end


-- Scratchpad special workspace

hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))

hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))


-- Scroll & mouse drag/resize binds

hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))

hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })

hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })


-- Audio and brightness hardware keys

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })

hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { locked = true, repeating = true })

hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true, repeating = true })

hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true, repeating = true })

hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })

hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })


-- Media playback keys (requires playerctl)

hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })

hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })

hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })

hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })


==> /home/nigle/.config/hypr/configs/look_and_feel.lua <==

-- Core visual settings and layouts

hl.config({

general = {

gaps_in = 5,

gaps_out = 20,

border_size = 2,

resize_on_border = false,

allow_tearing = false,

layout = "dwindle",


col = {

active_border = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },

inactive_border = "rgba(595959aa)",

},

},


decoration = {

rounding = 10,

rounding_power = 2,

active_opacity = 1.0,

inactive_opacity = 1.0,


shadow = {

enabled = true,

range = 4,

render_power = 3,

color = 0xee1a1a1a,

},


blur = {

enabled = true,

size = 3,

passes = 1,

vibrancy = 0.1696,

},

},


animations = {

enabled = true,

},


dwindle = {

preserve_split = true,

},


master = {

new_status = "master",

},


scrolling = {

fullscreen_on_one_column = true,

},


misc = {

force_default_wallpaper = -1,

disable_hyprland_logo = false,

},


layers = {

allow_new_top_layers_over_existing_fullscreen = true,

},

})


-- Bezier curves and spring

hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })

hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })

hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })

hl.curve("almostLinear", { type = "bezier", points = { { 0.5, 0.5 }, { 0.75, 1 } } })

hl.curve("quick", { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })

hl.curve("easy", { type = "spring", mass = 1, stiffness = 238.1191, damping = 24.21279333 })


-- Animation leaves

hl.animation({ leaf = "global", enabled = true, speed = 10, bezier = "default" })

hl.animation({ leaf = "border", enabled = true, speed = 5.39, bezier = "easeOutQuint" })

hl.animation({ leaf = "windows", enabled = true, speed = 4.79, spring = "easy" })

hl.animation({ leaf = "windowsIn", enabled = true, speed = 4.1, spring = "easy", style = "popin 87%" })

hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.49, bezier = "linear", style = "popin 87%" })

hl.animation({ leaf = "fadeIn", enabled = true, speed = 1.73, bezier = "almostLinear" })

hl.animation({ leaf = "fadeOut", enabled = true, speed = 1.46, bezier = "almostLinear" })

hl.animation({ leaf = "fade", enabled = true, speed = 3.03, bezier = "quick" })

hl.animation({ leaf = "layers", enabled = true, speed = 3.81, bezier = "easeOutQuint" })

hl.animation({ leaf = "layersIn", enabled = true, speed = 4, bezier = "easeOutQuint", style = "fade" })

hl.animation({ leaf = "layersOut", enabled = true, speed = 1.5, bezier = "linear", style = "fade" })

hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 1.79, bezier = "almostLinear" })

hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })

hl.animation({ leaf = "workspaces", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })

hl.animation({ leaf = "workspacesIn", enabled = true, speed = 1.21, bezier = "almostLinear", style = "fade" })

hl.animation({ leaf = "workspacesOut", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })

hl.animation({ leaf = "zoomFactor", enabled = true, speed = 7, bezier = "quick" })


==> /home/nigle/.config/hypr/configs/monitors.lua <==

-- Monitor configuration with native 100% scaling by default

-- Run `hyprctl monitors` to inspect exact connector names (e.g., eDP-1, DP-1, HDMI-A-1)


local primary_output = "" -- Leave empty for auto/all, or set e.g. "eDP-1"

local primary_mode = "preferred" -- Or explicit e.g. "1920x1080@120" or "2560x1440@165"

local primary_pos = "auto" -- Or explicit coordinates e.g. "0x0"

local primary_scale = 1 -- 1 = native 100% scale (prevents oversized UI windows)


hl.monitor({

output = primary_output,

mode = primary_mode,

position = primary_pos,

scale = primary_scale,

})


-- Fallback rule for any additional connected external display

hl.monitor({

output = "desc:*",

mode = "preferred",

position = "auto-right",

scale = 1,

})


hl.config({

xwayland = {

-- Forces XWayland clients to render unscaled and let Hyprland scale cleanly

force_zero_scaling = true,

},

cursor = {

no_hardware_cursors = false,

hide_on_key_press = true,

inactive_timeout = 10,

warp_on_change_workspace = 1,

},

})


==> /home/nigle/.config/hypr/configs/rules.lua <==

-- Optional smart gaps / no gaps when alone (uncomment to enable)

-- hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })

-- hl.workspace_rule({ workspace = "f[1]", gaps_out = 0, gaps_in = 0 })

-- hl.window_rule({

-- name = "no-gaps-wtv1",

-- match = { float = false, workspace = "w[tv1]" },

-- border_size = 0,

-- rounding = 0,

-- })

-- hl.window_rule({

-- name = "no-gaps-f1",

-- match = { float = false, workspace = "f[1]" },

-- border_size = 0,

-- rounding = 0,

-- })


-- Ignore maximize events from windows

local suppressMaximizeRule = hl.window_rule({

name = "suppress-maximize-events",

match = { class = ".*" },

suppress_event = "maximize",

})

-- suppressMaximizeRule:set_enabled(false)


-- Fix XWayland drag focus issues on empty/floating popups

hl.window_rule({

name = "fix-xwayland-drags",

match = {

class = "^$",

title = "^$",

xwayland = true,

float = true,

fullscreen = false,

pin = false,

},

no_focus = true,

})


-- Optional layer rule example

-- local overlayLayerRule = hl.layer_rule({

-- name = "no-anim-overlay",

-- match = { namespace = "^my-overlay$" },

-- no_anim = true,

-- })

-- overlayLayerRule:set_enabled(false)


-- Position hyprland-run helper window

hl.window_rule({

name = "move-hyprland-run",

match = { class = "hyprland-run" },

move = "20 monitor_h-120",

float = true,

})

hl.focus(...) only accepts directional strings ("left", "right", "up", "down"), not "next" or "prev", so passing { direction = "next" } or { direction = "prev" } into hl.dsp.focus(...) returns a non-dispatcher/error value to hl.bind(...) on lines 33 and 34 of keybinds.lua. In addition, colors.lua defines your red/black palette (accent1, accent2, accent3, bg) but look_and_feel.lua and input.lua aren't using colors.lua yet—and input.lua currently duplicates the entire look_and_feel.lua config table with cyan/green border colors instead of your ULTRAKILL red theme.
Fix keybinds.lua and Apply Your ULTRAKILL Red Palette
1
Fix Lines 33–34 in configs/keybinds.lua
1 min

Replace the invalid hl.dsp.focus({ direction = "next" }) and hl.dsp.focus({ direction = "prev" }) calls on lines 33–34 of ~/.config/hypr/configs/keybinds.lua with hl.dsp.focus({ direction = "right" }) and hl.dsp.focus({ direction = "left" }) (or remove them if you only want directional arrow focus).
Bash

sed -i '33s/direction = "next"/direction = "right"/' ~/.config/hypr/configs/keybinds.lua
sed -i '34s/direction = "prev"/direction = "left"/' ~/.config/hypr/configs/keybinds.lua
nl -ba ~/.config/hypr/configs/keybinds.lua | sed -n '30,38p'

Verification: Lines 33 and 34 show direction = "right" and direction = "left" with no "next" or "prev".
2
Wire colors.lua Into look_and_feel.lua (ULTRAKILL Red Theme)
1 min

Update ~/.config/hypr/configs/look_and_feel.lua so it pulls accent1, accent2, accent3, and bg from configs.colors for your red borders and dark aesthetic instead of cyan/green values.
Bash

cat << 'EOF' > ~/.config/hypr/configs/look_and_feel.lua
local colors = require("configs.colors")

-- Core visual settings and layouts
hl.config({
    general = {
        gaps_in          = 5,
        gaps_out         = 20,
        border_size      = 2,
        resize_on_border = false,
        allow_tearing    = false,
        layout           = "dwindle",

        col = {
            active_border   = { colors = { colors.accent1, colors.accent2 }, angle = 45 },
            inactive_border = colors.muted,
        },
    },

    decoration = {
        rounding         = 4,
        rounding_power   = 2,
        active_opacity   = 1.0,
        inactive_opacity = 0.96,

        shadow = {
            enabled      = true,
            range        = 12,
            render_power = 3,
            color        = colors.accent2,
        },

        blur = {
            enabled  = true,
            size     = 3,
            passes   = 1,
            vibrancy = 0.1696,
        },
    },

    animations = {
        enabled = true,
    },

    dwindle = {
        preserve_split = true,
    },

    master = {
        new_status = "master",
    },

    scrolling = {
        fullscreen_on_one_column = true,
    },

    misc = {
        force_default_wallpaper = -1,
        disable_hyprland_logo   = false,
    },

    layers = {
        allow_new_top_layers_over_existing_fullscreen = true,
    },
})

-- Bezier curves and spring
hl.curve("easeOutQuint",   { type = "bezier", points = { { 0.23, 1 },    { 0.32, 1 } } })
hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })
hl.curve("linear",         { type = "bezier", points = { { 0, 0 },       { 1, 1 } } })
hl.curve("almostLinear",   { type = "bezier", points = { { 0.5, 0.5 },   { 0.75, 1 } } })
hl.curve("quick",          { type = "bezier", points = { { 0.15, 0 },    { 0.1, 1 } } })
hl.curve("easy",           { type = "spring", mass = 1, stiffness = 238.1191, damping = 24.21279333 })

-- Animation leaves
hl.animation({ leaf = "global",        enabled = true, speed = 10,   bezier = "default" })
hl.animation({ leaf = "border",        enabled = true, speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows",       enabled = true, speed = 4.79, spring = "easy" })
hl.animation({ leaf = "windowsIn",     enabled = true, speed = 4.1,  spring = "easy",         style = "popin 87%" })
hl.animation({ leaf = "windowsOut",    enabled = true, speed = 1.49, bezier = "linear",       style = "popin 87%" })
hl.animation({ leaf = "fadeIn",        enabled = true, speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",       enabled = true, speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade",          enabled = true, speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers",        enabled = true, speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",      enabled = true, speed = 4,    bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true, speed = 1.5,  bezier = "linear",       style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true, speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces",    enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesIn",  enabled = true, speed = 1.21, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "zoomFactor",    enabled = true, speed = 7,    bezier = "quick" })
EOF

Verification: look_and_feel.lua references colors.accent1, colors.accent2, and colors.muted instead of hardcoded cyan/green strings.
3
Reload Hyprland and Verify Zero Errors
30 sec

Run hyprctl reload and check hyprctl configerrors to confirm all modules load cleanly.
Bash

hyprctl reload
hyprctl configerrors

Verification: hyprctl reload outputs ok and hyprctl configerrors returns empty output with no hl.focus or hl.bind errors.
Helpful Video Guides

    Hyprland Configuration Reload & Error Debugging (hyprctl configerrors)

    Hyprland Keybinds & Dispatchers Setup Guide

autostart doesnt work

In Hyprland's Lua API, top-level hl.exec_cmd(...) runs immediately every time the config parses (including reloads), whereas startup-only daemons belong inside an hl.on("hyprland.start", ...) event hook—or you may simply need to re-login / restart Hyprland after fixing the earlier keybinds.lua errors, since hyprctl reload does not re-trigger startup hooks.
Fix and Verify configs/autostart.lua

    Wrap your startup daemons in hl.on("hyprland.start", ...) (and ensure waybar is running now):
    Update ~/.config/hypr/configs/autostart.lua so background services launch cleanly at session start, and also launch any missing daemon immediately in your current session.
    Bash

    cat << 'EOF' > ~/.config/hypr/configs/autostart.lua
    hl.on("hyprland.start", function()
        hl.exec_cmd("waybar")
        hl.exec_cmd("swww-daemon")
        hl.exec_cmd("dunst")
        hl.exec_cmd("wl-paste --type text --watch cliphist store")
    end)
    EOF

        Verification: cat ~/.config/hypr/configs/autostart.lua shows the four hl.exec_cmd calls inside hl.on("hyprland.start", function() ... end).

    Test reloading and check which autostart processes are currently running:
    Bash

    hyprctl reload
    hyprctl configerrors
    pgrep -a "waybar|swww-daemon|dunst|wl-paste"

        Verification: hyprctl configerrors outputs nothing, and pgrep lists which daemons are already active.

    Start any daemon not yet running in your current session, or test a fresh login:
    Because hyprland.start fires when Hyprland initializes, start any missing service manually once for the current session, or exit Hyprland (Super + M or hyprctl dispatch exit) and log back in to verify full autostart from cold boot.
    Bash

    pgrep -x waybar >/dev/null || waybar &
    pgrep -x swww-daemon >/dev/null || swww-daemon &
    pgrep -x dunst >/dev/null || dunst &
    pgrep -f "wl-paste" >/dev/null || wl-paste --type text --watch cliphist store &
    disown

        Verification: After logging out and back into Hyprland, pgrep -a "waybar|swww-daemon|dunst|wl-paste" shows all four processes running automatically.

Helpful Video Guides

    Hyprland Autostart Configuration & Background Daemons Guide

    Debugging Hyprland Config & Startup Services

wallpaper is over here "/home/nigle/Pictures/wallpaper/wallpaper.jpg

To set /home/nigle/Pictures/wallpaper/wallpaper.jpg automatically on login via swww, start swww-daemon in autostart.lua and then run swww img pointing to that exact file path (with a brief pause so the daemon socket is ready).
Configure swww Wallpaper in configs/autostart.lua

    Verify the wallpaper file exists at that path:
    Bash

    ls -lh /home/nigle/Pictures/wallpaper/wallpaper.jpg

        Verification: The command prints the file size and details without No such file or directory.

    Add swww img to ~/.config/hypr/configs/autostart.lua:
    Bash

    cat << 'EOF' > ~/.config/hypr/configs/autostart.lua
    hl.on("hyprland.start", function()
        hl.exec_cmd("waybar")
        hl.exec_cmd("dunst")
        hl.exec_cmd("wl-paste --type text --watch cliphist store")
        hl.exec_cmd("sh -c 'swww-daemon & sleep 0.5 && swww img /home/nigle/Pictures/wallpaper/wallpaper.jpg'")
    end)
    EOF

        Verification: cat ~/.config/hypr/configs/autostart.lua shows the swww img /home/nigle/Pictures/wallpaper/wallpaper.jpg command inside hl.on("hyprland.start", ...).

    Apply the wallpaper immediately in your current session:
    Bash

    pgrep -x swww-daemon >/dev/null || (swww-daemon & sleep 0.5)
    swww img /home/nigle/Pictures/wallpaper/wallpaper.jpg --transition-type fade --transition-duration 1
    hyprctl reload
    hyprctl configerrors

        Verification: Your desktop background updates immediately to /home/nigle/Pictures/wallpaper/wallpaper.jpg (and swww remembers it across daemon restarts), while hyprctl configerrors outputs nothing.

Helpful Video Guides

    Setting Wallpapers on Hyprland with swww (swww-daemon & swww img)

    Hyprland Autostart & Background Services Setup

no background just the default one

If you still see Hyprland's default wallpaper instead of /home/nigle/Pictures/wallpaper/wallpaper.jpg, either swww-daemon isn't running yet, swww hasn't been installed or updated (awww replaced swww on newer Arch packages), or misc.force_default_wallpaper / disable_hyprland_logo in look_and_feel.lua is still drawing Hyprland's default mascot background over the root layer.
Diagnose and Force Your Wallpaper to Display

    Test swww directly in the terminal and check for errors:
    Run swww manually in Kitty to see the exact error message (such as command not found, Socket file not found, or No outputs found).
    Bash

    which swww swww-daemon awww awww-daemon 2>&1
    pgrep -a "swww|awww"
    swww img /home/nigle/Pictures/wallpaper/wallpaper.jpg

        Verification: If swww img succeeds, your wallpaper changes immediately; if it prints an error, read the exact line (e.g., if swww was renamed to awww on your Arch install, use awww-daemon and awww img).

    Disable Hyprland's default mascot wallpaper in configs/look_and_feel.lua and configs/input.lua:
    Both look_and_feel.lua and input.lua currently set force_default_wallpaper = -1 and disable_hyprland_logo = false, which forces Hyprland's built-in anime/mascot wallpaper whenever no external wallpaper layer is active. Set force_default_wallpaper = 0 and disable_hyprland_logo = true in both files:
    Bash

    sed -i 's/force_default_wallpaper = -1/force_default_wallpaper = 0/g' ~/.config/hypr/configs/look_and_feel.lua ~/.config/hypr/configs/input.lua
    sed -i 's/disable_hyprland_logo   = false/disable_hyprland_logo   = true/g' ~/.config/hypr/configs/look_and_feel.lua ~/.config/hypr/configs/input.lua
    hyprctl reload

        Verification: Hyprland's default mascot background disappears immediately (revealing either your swww image or a clean black background).

    Start swww-daemon cleanly in the background and load the image:
    If swww-daemon wasn't running (or died because it ran inside a subshell that exited), launch it detached with nohup or setsid and apply the wallpaper:
    Bash

    pkill -x swww-daemon 2>/dev/null || true
    setsid swww-daemon >/dev/null 2>&1 &
    sleep 0.5
    swww img /home/nigle/Pictures/wallpaper/wallpaper.jpg --transition-type none

        Verification: swww query outputs your monitor name (eDP-1 or similar) and currently displaying: image: /home/nigle/Pictures/wallpaper/wallpaper.jpg.

    Update configs/autostart.lua so it persists across reboots:
    Once step 3 displays your wallpaper, write the working command into ~/.config/hypr/configs/autostart.lua (using awww instead of swww if step 1 showed awww is installed):
    Bash

    cat << 'EOF' > ~/.config/hypr/configs/autostart.lua
    hl.on("hyprland.start", function()
        hl.exec_cmd("waybar")
        hl.exec_cmd("dunst")
        hl.exec_cmd("wl-paste --type text --watch cliphist store")
        hl.exec_cmd("swww-daemon")
        hl.exec_cmd("sleep 0.5 && swww img /home/nigle/Pictures/wallpaper/wallpaper.jpg")
    end)
    EOF
    hyprctl reload
    hyprctl configerrors

        Verification: hyprctl configerrors outputs nothing, and logging out and back into Hyprland loads /home/nigle/Pictures/wallpaper/wallpaper.jpg automatically.

Helpful Video Guides

    Fixing swww Wallpaper Not Showing on Hyprland (swww-daemon & force_default_wallpaper)

    Arch Linux Hyprland swww / awww Wallpaper Setup Guide

ok i want to update my github to my current files

Stage all your updated Lua configuration files in ~/.config/hypr, commit them, and push them to the main branch of your GitHub repository.
Push Updated Configs to GitHub

    Review your modified files and stage everything:
    Bash

    cd ~/.config/hypr
    git status
    git add -A

        Verification: git status lists all updated files (configs/autostart.lua, configs/keybinds.lua, configs/look_and_feel.lua, configs/input.lua, etc.) under Changes to be committed.

    Commit the changes with a descriptive message:
    Bash

    git commit -m "Fix keybinds, autostart, wallpaper, and apply ULTRAKILL red theme"

        Verification: Git outputs a summary of changed files and insertions/deletions with working tree clean.

    Push the commit to GitHub:
    Bash

    git push origin main

    (If GitHub rejects the push because the remote repo has an initial commit or README that isn't on your local branch, run git pull --rebase origin main first, then git push origin main.)

        Verification: Refreshing [https://github.com/Butter-restart/hyprland-lua-config](https://github.com/Butter-restart/hyprland-lua-config) in your browser shows the latest commit message and updated .lua files.

Okk I need you to make me a read me file for this repo telling people how to install it....system requirement...pre install requirements etc....but you need to style it to the way i text I will send you an example read me I made

Send it over whenever you're ready! Paste the example README you made right here, and I'll match your exact style, tone, and formatting for your Hyprland Lua config repo (covering system requirements, pre-install packages, installation steps, and keybinds).

# ALRRRIGGGGTTT!!!


so I put a "Tess" banner at the top, kept a ghost logo (`ghost.txt`) cuz like why not, and set up sectioned boxes with red keys, progress bars, and pacman colors at the bottom.


## Peeeewop


Took me like an hour but I like how it looks

<img width="1545" height="926" alt="Fastfetchimg" src="https://github.com/user-attachments/assets/aeaf23de-a925-4c1f-aa94-85b2f03ded5f" />




## SO YOU WANNA USE THIS EH


Warning: Don’t blindly use my settings unless you know what that entails. Use at your own risk!

drop the files into `~/.config/fastfetch/`:

if you dont have that directory (peasant)

then


```bash

mkdir -p ~/.config/fastfetch

cp config.jsonc ghost.txt DESCRIPTION.txt ~/.config/fastfetch/

```


then run:


```bash

fastfetch

```


## notes / things to keep in mind


-You need a linux based os

    you'll want a nerd font set in your terminal or some of the icons/lines will look like boxes.
    if you swap the logo in `config.jsonc`, keep the path pointing to `~/.config/fastfetch/...` so it finds the file no matter where you run `fastfetch` from.

Markdown

# ALRRRIGGGGTTT!!!

so I set up a modular Hyprland config in pure Lua (`hyprland.lua` + `configs/`), went with an ULTRAKILL blood-red and pitch-black theme because why not, and split everything into clean files so it doesn't turn into a 500-line nightmare.

## Peeeewop
Conversation with Gemini

The error banner on your screen points to three exact issues in your Lua configs: autostart.lua calls a nonexistent load_module function on line 29, hl.focus(...) only accepts "left", "right", "up", or "down" (not "next" or "prev"), and line 33 of keybinds.lua passes a non-dispatcher / nil value to hl.bind(...) instead of a dispatcher like hl.dsp.window.close() or a Lua function.
Fix autostart.lua and keybinds.lua
1
Remove load_module From configs/autostart.lua
1 min

Open ~/.config/hypr/configs/autostart.lua (around line 29) and remove or replace any load_module(...) call with standard Lua require(...) or hl.exec_cmd(...).
Bash

nl -ba ~/.config/hypr/configs/autostart.lua | sed -n '20,35p'

Replace the offending line (or rewrite autostart.lua cleanly with hl.exec_cmd(...) for your bar/wallpaper/clipboard helpers):
Bash

cat << 'EOF' > ~/.config/hypr/configs/autostart.lua
hl.exec_cmd("waybar")
hl.exec_cmd("swww-daemon")
hl.exec_cmd("dunst")
hl.exec_cmd("wl-paste --type text --watch cliphist store")
EOF

Verification: Running hyprctl reload && hyprctl configerrors no longer shows attempt to call a nil value (global 'load_module').
2
Fix hl.focus Directions and hl.bind Dispatchers in configs/keybinds.lua
1 min

Inspect lines 25–40 of ~/.config/hypr/configs/keybinds.lua to see where "next", "prev", and line 33's hl.bind sit.
Bash

nl -ba ~/.config/hypr/configs/keybinds.lua | sed -n '25,40p'

Change any hl.focus("next") / hl.focus("prev") calls to "left", "right", "up", or "down", and ensure every hl.bind(...) receives a valid dispatcher such as hl.dsp.window.close() or function() ... end:
Lua

hl.bind("SUPER + C", hl.dsp.window.close())
hl.bind("SUPER + left", hl.focus("left"))
hl.bind("SUPER + right", hl.focus("right"))
hl.bind("SUPER + up", hl.focus("up"))
hl.bind("SUPER + down", hl.focus("down"))

Verification: Run hyprctl reload && hyprctl configerrors — the errors on keybinds.lua line 33 and the invalid hl.focus directions disappear.
3
Check Any Remaining Error Beyond (1 more...)
30 sec

The banner ends with (1 more...), so check the full output of hyprctl configerrors after reloading to catch that last item.
Bash

hyprctl reload
hyprctl configerrors

Verification: hyprctl configerrors prints nothing (zero remaining errors) and the red error banner disappears from your screen.
Helpful Video Guides

    Debugging Hyprland Config Errors with hyprctl configerrors

    Hyprland Keybinds & Dispatchers Setup Guide

how do I upload my config files to github so you can see them better

Push your ~/.config/hypr folder (and any related config folders) to a GitHub repository under your Butter-restart account using git in the terminal—or paste the specific files directly into chat if you prefer not to create a repo.
1. Create a Repository and Push ~/.config/hypr via Git
1
Create a New Repository on GitHub
1 min

Sign in to GitHub (Butter-restart), create a new repository (for example hyprland-lua-config), and copy its HTTPS or SSH remote URL.
Verification: GitHub displays the empty repository page with a clone URL like [https://github.com/Butter-restart/hyprland-lua-config.git](https://github.com/Butter-restart/hyprland-lua-config.git).
2
Initialize Git and Commit Your Hyprland Configs
1 min

Open Kitty and initialize a Git repository inside ~/.config/hypr, then stage and commit your files.
Bash

cd ~/.config/hypr
git init -b main
git config user.name "Butter-restart"
git config user.email "your-github-email@example.com"
git add .
git commit -m "Add modular Hyprland Lua configs"

Verification: git status reports nothing to commit, working tree clean on branch main.
3
Connect the Remote and Push
1 min

Add your GitHub repository as origin and push your main branch (if prompted for a password over HTTPS, use a GitHub Personal Access Token or switch to SSH keys).
Bash

git remote add origin https://github.com/Butter-restart/hyprland-lua-config.git
git push -u origin main

Verification: Refreshing your GitHub repository page in the browser shows hyprland.lua and configs/.
2. Alternative: Dump Your Config Files Directly in Terminal

If you want to paste the exact contents straight into chat without setting up a repo or token right now, print the files with line numbers:
Bash

head -n 200 ~/.config/hypr/hyprland.lua ~/.config/hypr/configs/*.lua

    Verification: Your terminal prints each file path followed by its exact lines so you can copy-paste them cleanly.

Helpful Video Guides

    Git & GitHub Crash Course: Init, Commit, Push Existing Project

    Setting Up GitHub SSH Keys on Linux (Arch)

[nigle@archlinux hypr]$ cd ~/.config/hypr

git init -b main

git config user.name "Butter-restart"

git config user.email nihalnoushad262@gmail.com

git add .

git commit -m "Add modular Hyprland Lua configs"

warning: re-init: ignored --initial-branch=main

Reinitialized existing Git repository in /home/nigle/.config/hypr/.git/

On branch main

nothing to commit, working tree clean

[nigle@archlinux hypr]$ git remote add origin https://github.com/Butter-restart/hyprland-lua-config.git

git push -u origin main

error: remote origin already exists.

remote: Repository not found.

fatal: repository 'https://github.com/Butter-restart/hyprland-lua-config.git/' not found

[nigle@archlinux hypr]$ ^C

[nigle@archlinux hypr]$

git push failed because the repository [https://github.com/Butter-restart/hyprland-lua-config.git](https://github.com/Butter-restart/hyprland-lua-config.git) hasn't been created on GitHub yet (Repository not found), and origin was already set earlier (remote origin already exists). Also note that ~/.config/hypr was already a Git repo (Reinitialized existing Git repository), which is why git commit said nothing to commit, working tree clean.
Fix the Remote and Push to GitHub
1
Create the Repository on GitHub
1 min

Go to [https://github.com/new](https://github.com/new) while signed in as Butter-restart, name the repository hyprland-lua-config (keep it empty—do not initialize with a README or .gitignore), and click Create repository.
Verification: GitHub opens the repository setup page showing [https://github.com/Butter-restart/hyprland-lua-config.git](https://github.com/Butter-restart/hyprland-lua-config.git).
2
Update the Existing origin Remote URL
20 sec

Since origin already exists from a previous attempt, use git remote set-url instead of git remote add.
Bash

git remote set-url origin https://github.com/Butter-restart/hyprland-lua-config.git
git remote -v

Verification: git remote -v displays origin pointing to [https://github.com/Butter-restart/hyprland-lua-config.git](https://github.com/Butter-restart/hyprland-lua-config.git) for both fetch and push.
3
Push Your Committed Configs to main
1 min

Ensure your files are staged/committed and push main to GitHub (if Git prompts for credentials, enter your GitHub username and a Personal Access Token rather than your account password).
Bash

git status
git push -u origin main

Verification: The push completes without Repository not found and refreshing [https://github.com/Butter-restart/hyprland-lua-config](https://github.com/Butter-restart/hyprland-lua-config) shows hyprland.lua and configs/.
Helpful Video Guides

    Fixing remote origin already exists & Pushing to GitHub

    Creating a GitHub Repository & Pushing Existing Code

https://github.com/Butter-restart/hyprland-lua-config

I wasn't able to access that GitHub repository directly. If you still want an answer based on the repository you shared, you can paste the contents of your Lua config files here (or the output of hyprctl configerrors), and I'll help debug and fix them based on that.
Paste Your Config Files Directly in Terminal

If you want to grab everything cleanly without leaving your terminal, print your Lua files and current errors in one go:
Bash

hyprctl configerrors
head -n 200 ~/.config/hypr/hyprland.lua ~/.config/hypr/configs/*.lua

    Verification: Your terminal prints the exact lines and error messages so you can copy and paste them directly into this chat.

Helpful Video Guides

    Debugging Hyprland Config Errors with hyprctl configerrors

    Hyprland Configuration Setup & Keybinds Troubleshooting

is there anyway for you to view it

GitHub blocks direct page scraping on repository pages, or the repository is set to Private (which returns a fetch error without a login). If the repository is public, I can read the direct raw.githubusercontent.com file links once you give me the exact file paths—or you can copy all your files to the clipboard in a single terminal command and paste them here.
1. Copy All Config Files to Your Clipboard in One Command

Since you already have wl-clipboard (wl-copy) installed, pipe all your Lua files and current errors directly to your clipboard and press Ctrl + V in this chat:
Bash

{ hyprctl configerrors; head -n 200 ~/.config/hypr/hyprland.lua ~/.config/hypr/configs/*.lua; } | wl-copy

    Verification: Pressing Ctrl + V in the chat box pastes every file header, line of code, and error message at once.

2. Alternatively: Share Direct Raw GitHub Links (Public Repos Only)

If [https://github.com/Butter-restart/hyprland-lua-config](https://github.com/Butter-restart/hyprland-lua-config) is set to Public (check Settings > General > Danger Zone > Change repository visibility on GitHub), paste the direct raw.githubusercontent.com URLs for each file on branch main:

    [https://raw.githubusercontent.com/Butter-restart/hyprland-lua-config/main/hyprland.lua](https://raw.githubusercontent.com/Butter-restart/hyprland-lua-config/main/hyprland.lua)

    [https://raw.githubusercontent.com/Butter-restart/hyprland-lua-config/main/configs/colors.lua](https://raw.githubusercontent.com/Butter-restart/hyprland-lua-config/main/configs/colors.lua)

    [https://raw.githubusercontent.com/Butter-restart/hyprland-lua-config/main/configs/look_and_feel.lua](https://raw.githubusercontent.com/Butter-restart/hyprland-lua-config/main/configs/look_and_feel.lua)

    [https://raw.githubusercontent.com/Butter-restart/hyprland-lua-config/main/configs/keybinds.lua](https://raw.githubusercontent.com/Butter-restart/hyprland-lua-config/main/configs/keybinds.lua)

    [https://raw.githubusercontent.com/Butter-restart/hyprland-lua-config/main/configs/autostart.lua](https://raw.githubusercontent.com/Butter-restart/hyprland-lua-config/main/configs/autostart.lua)

    [https://raw.githubusercontent.com/Butter-restart/hyprland-lua-config/main/configs/monitors.lua](https://raw.githubusercontent.com/Butter-restart/hyprland-lua-config/main/configs/monitors.lua)

Helpful Video Guides

    Using wl-copy & wl-paste on Wayland / Hyprland

    Changing GitHub Repository Visibility (Private vs Public)

=[C]:-1: hl.focus: invalid direction "next" (expected left/right/up/down)

/home/nigle/.config/hypr/configs/keybinds.lua:33: hl.bind: expected a dispatcher (e.g. hl.dsp.window.close()) or a lua function

=[C]:-1: hl.focus: invalid direction "prev" (expected left/right/up/down)

/home/nigle/.config/hypr/configs/keybinds.lua:34: hl.bind: expected a dispatcher (e.g. hl.dsp.window.close()) or a lua function


==> /home/nigle/.config/hypr/hyprland.lua <==

-- Main Hyprland 0.57 Lua configuration entry point

-- Modular layout under ~/.config/hypr/configs/


local config_dir = (os.getenv("XDG_CONFIG_HOME") or (os.getenv("HOME") .. "/.config")) .. "/hypr"

package.path = package.path .. ";" .. config_dir .. "/?.lua;" .. config_dir .. "/?/init.lua"


-- Core modifier and default application definitions

mainMod = "SUPER"

terminal = "kitty"

fileManager = "nautilus"

browser = "firefox"

menu = "rofi -show drun -show-icons"

runMenu = "rofi -show run"

windowSwitcher = "rofi -show window"

screenshotCmd = "grim -g \"$(slurp)\" - | wl-copy"

fullScreenShot = "grim - | wl-copy"

colorPickerCmd = "hyprpicker -a"

lockCmd = "hyprlock"

audioMixer = "pavucontrol"

bluetoothGui = "blueman-manager"

networkGui = "nm-connection-editor"

themeManager = "nwg-look"

displayManager = "nwg-displays"


-- Helper to safely require optional or split modules

local function load_module(mod_name, required)

local ok, err = pcall(require, mod_name)

if not ok then

local msg = string.format("Failed loading '%s': %s", mod_name, tostring(err))

if hl and hl.exec_cmd then

hl.exec_cmd("notify-send -u critical 'Hyprland Lua Config Error' " .. string.format("%q", msg))

end

if required then

error(msg)

end

end

end


-- Load core configuration modules in dependency order

load_module("configs.monitors", true)

load_module("configs.autostart", true)

load_module("configs.look_and_feel", true)

load_module("configs.input", true)

load_module("configs.keybinds", true)

load_module("configs.rules", true)


==> /home/nigle/.config/hypr/configs/autostart.lua <==

hl.exec_cmd("waybar")

hl.exec_cmd("swww-daemon")

hl.exec_cmd("dunst")

hl.exec_cmd("wl-paste --type text --watch cliphist store")


==> /home/nigle/.config/hypr/configs/colors.lua <==

return {

bg = "rgba(10, 10, 12, 0.92)",

fg = "rgba(245, 245, 245, 1.0)",

accent1 = "rgba(220, 38, 38, 0.98)",

accent2 = "rgba(185, 28, 28, 0.98)",

accent3 = "rgba(239, 68, 68, 0.98)",

muted = "rgba(39, 39, 42, 0.75)",

}


==> /home/nigle/.config/hypr/configs/input.lua <==

-- Core visual settings and layouts

hl.config({

general = {

gaps_in = 5,

gaps_out = 20,

border_size = 2,

resize_on_border = false,

allow_tearing = false,

layout = "dwindle",


col = {

active_border = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },

inactive_border = "rgba(595959aa)",

},

},


decoration = {

rounding = 10,

rounding_power = 2,

active_opacity = 1.0,

inactive_opacity = 1.0,


shadow = {

enabled = true,

range = 4,

render_power = 3,

color = 0xee1a1a1a,

},


blur = {

enabled = true,

size = 3,

passes = 1,

vibrancy = 0.1696,

},

},


animations = {

enabled = true,

},


dwindle = {

preserve_split = true,

},


master = {

new_status = "master",

},


scrolling = {

fullscreen_on_one_column = true,

},


misc = {

force_default_wallpaper = -1,

disable_hyprland_logo = false,

},


layers = {

allow_new_top_layers_over_existing_fullscreen = true,

},

})


-- Bezier curves and spring

hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })

hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })

hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })

hl.curve("almostLinear", { type = "bezier", points = { { 0.5, 0.5 }, { 0.75, 1 } } })

hl.curve("quick", { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })

hl.curve("easy", { type = "spring", mass = 1, stiffness = 238.1191, damping = 24.21279333 })


-- Animation leaves

hl.animation({ leaf = "global", enabled = true, speed = 10, bezier = "default" })

hl.animation({ leaf = "border", enabled = true, speed = 5.39, bezier = "easeOutQuint" })

hl.animation({ leaf = "windows", enabled = true, speed = 4.79, spring = "easy" })

hl.animation({ leaf = "windowsIn", enabled = true, speed = 4.1, spring = "easy", style = "popin 87%" })

hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.49, bezier = "linear", style = "popin 87%" })

hl.animation({ leaf = "fadeIn", enabled = true, speed = 1.73, bezier = "almostLinear" })

hl.animation({ leaf = "fadeOut", enabled = true, speed = 1.46, bezier = "almostLinear" })

hl.animation({ leaf = "fade", enabled = true, speed = 3.03, bezier = "quick" })

hl.animation({ leaf = "layers", enabled = true, speed = 3.81, bezier = "easeOutQuint" })

hl.animation({ leaf = "layersIn", enabled = true, speed = 4, bezier = "easeOutQuint", style = "fade" })

hl.animation({ leaf = "layersOut", enabled = true, speed = 1.5, bezier = "linear", style = "fade" })

hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 1.79, bezier = "almostLinear" })

hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })

hl.animation({ leaf = "workspaces", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })

hl.animation({ leaf = "workspacesIn", enabled = true, speed = 1.21, bezier = "almostLinear", style = "fade" })

hl.animation({ leaf = "workspacesOut", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })

hl.animation({ leaf = "zoomFactor", enabled = true, speed = 7, bezier = "quick" })


==> /home/nigle/.config/hypr/configs/keybinds.lua <==

local focuslockFlag = (os.getenv("XDG_RUNTIME_DIR") or "/tmp") .. "/hypr-focuslock"

local focuslocked = io.open(focuslockFlag, "r") ~= nil

local focuslockToggle = hl.dsp.exec_cmd(

'f="' .. focuslockFlag .. '"; if [ -e "$f" ]; then rm "$f"; else touch "$f"; fi; hyprctl reload'

)


hl.bind(mainMod .. " + SHIFT + X", focuslockToggle)

hl.define_submap("focuslock", function()

hl.bind(mainMod .. " + SHIFT + X", focuslockToggle)

end)


hl.on("config.reloaded", function()

hl.dispatch(hl.dsp.submap(focuslocked and "focuslock" or "reset"))

end)



-- Application launch binds

hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal))

hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))

hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser))

hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu))


-- Window & session management

local closeWindowBind = hl.bind(mainMod .. " + C", hl.dsp.window.close())

-- closeWindowBind:set_enabled(false)


hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))

hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))

hl.bind(mainMod .. " + SHIFT + V", hl.dsp.exec_cmd("hyprctl dispatch workspaceopt allfloat"))

hl.bind(mainMod .. " + ALT + V", hl.dsp.exec_cmd("cliphist list | rofi -dmenu -p 'Clipboard' | cliphist decode | wl-copy"))

hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())

hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))

hl.bind("ALT + Tab", hl.dsp.focus({ direction = "next" }), { repeating = true })

hl.bind("ALT + SHIFT + Tab", hl.dsp.focus({ direction = "prev" }), { repeating = true })


-- Fullscreen binds (0 = true fullscreen, 1 = maximized with bar/gaps)

hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = 0 }))

hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen({ mode = 1 }))


-- Focus movement with arrow keys

hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))

hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))

hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))

hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))


-- Workspaces 1-10 (0 = workspace 10)

for i = 1, 10 do

local key = i % 10

hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))

hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))

end


-- Scratchpad special workspace

hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))

hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))


-- Scroll & mouse drag/resize binds

hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))

hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })

hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })


-- Audio and brightness hardware keys

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })

hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { locked = true, repeating = true })

hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true, repeating = true })

hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true, repeating = true })

hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })

hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })


-- Media playback keys (requires playerctl)

hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })

hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })

hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })

hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })


==> /home/nigle/.config/hypr/configs/look_and_feel.lua <==

-- Core visual settings and layouts

hl.config({

general = {

gaps_in = 5,

gaps_out = 20,

border_size = 2,

resize_on_border = false,

allow_tearing = false,

layout = "dwindle",


col = {

active_border = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },

inactive_border = "rgba(595959aa)",

},

},


decoration = {

rounding = 10,

rounding_power = 2,

active_opacity = 1.0,

inactive_opacity = 1.0,


shadow = {

enabled = true,

range = 4,

render_power = 3,

color = 0xee1a1a1a,

},


blur = {

enabled = true,

size = 3,

passes = 1,

vibrancy = 0.1696,

},

},


animations = {

enabled = true,

},


dwindle = {

preserve_split = true,

},


master = {

new_status = "master",

},


scrolling = {

fullscreen_on_one_column = true,

},


misc = {

force_default_wallpaper = -1,

disable_hyprland_logo = false,

},


layers = {

allow_new_top_layers_over_existing_fullscreen = true,

},

})


-- Bezier curves and spring

hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })

hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })

hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })

hl.curve("almostLinear", { type = "bezier", points = { { 0.5, 0.5 }, { 0.75, 1 } } })

hl.curve("quick", { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })

hl.curve("easy", { type = "spring", mass = 1, stiffness = 238.1191, damping = 24.21279333 })


-- Animation leaves

hl.animation({ leaf = "global", enabled = true, speed = 10, bezier = "default" })

hl.animation({ leaf = "border", enabled = true, speed = 5.39, bezier = "easeOutQuint" })

hl.animation({ leaf = "windows", enabled = true, speed = 4.79, spring = "easy" })

hl.animation({ leaf = "windowsIn", enabled = true, speed = 4.1, spring = "easy", style = "popin 87%" })

hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.49, bezier = "linear", style = "popin 87%" })

hl.animation({ leaf = "fadeIn", enabled = true, speed = 1.73, bezier = "almostLinear" })

hl.animation({ leaf = "fadeOut", enabled = true, speed = 1.46, bezier = "almostLinear" })

hl.animation({ leaf = "fade", enabled = true, speed = 3.03, bezier = "quick" })

hl.animation({ leaf = "layers", enabled = true, speed = 3.81, bezier = "easeOutQuint" })

hl.animation({ leaf = "layersIn", enabled = true, speed = 4, bezier = "easeOutQuint", style = "fade" })

hl.animation({ leaf = "layersOut", enabled = true, speed = 1.5, bezier = "linear", style = "fade" })

hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 1.79, bezier = "almostLinear" })

hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })

hl.animation({ leaf = "workspaces", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })

hl.animation({ leaf = "workspacesIn", enabled = true, speed = 1.21, bezier = "almostLinear", style = "fade" })

hl.animation({ leaf = "workspacesOut", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })

hl.animation({ leaf = "zoomFactor", enabled = true, speed = 7, bezier = "quick" })


==> /home/nigle/.config/hypr/configs/monitors.lua <==

-- Monitor configuration with native 100% scaling by default

-- Run `hyprctl monitors` to inspect exact connector names (e.g., eDP-1, DP-1, HDMI-A-1)


local primary_output = "" -- Leave empty for auto/all, or set e.g. "eDP-1"

local primary_mode = "preferred" -- Or explicit e.g. "1920x1080@120" or "2560x1440@165"

local primary_pos = "auto" -- Or explicit coordinates e.g. "0x0"

local primary_scale = 1 -- 1 = native 100% scale (prevents oversized UI windows)


hl.monitor({

output = primary_output,

mode = primary_mode,

position = primary_pos,

scale = primary_scale,

})


-- Fallback rule for any additional connected external display

hl.monitor({

output = "desc:*",

mode = "preferred",

position = "auto-right",

scale = 1,

})


hl.config({

xwayland = {

-- Forces XWayland clients to render unscaled and let Hyprland scale cleanly

force_zero_scaling = true,

},

cursor = {

no_hardware_cursors = false,

hide_on_key_press = true,

inactive_timeout = 10,

warp_on_change_workspace = 1,

},

})


==> /home/nigle/.config/hypr/configs/rules.lua <==

-- Optional smart gaps / no gaps when alone (uncomment to enable)

-- hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })

-- hl.workspace_rule({ workspace = "f[1]", gaps_out = 0, gaps_in = 0 })

-- hl.window_rule({

-- name = "no-gaps-wtv1",

-- match = { float = false, workspace = "w[tv1]" },

-- border_size = 0,

-- rounding = 0,

-- })

-- hl.window_rule({

-- name = "no-gaps-f1",

-- match = { float = false, workspace = "f[1]" },

-- border_size = 0,

-- rounding = 0,

-- })


-- Ignore maximize events from windows

local suppressMaximizeRule = hl.window_rule({

name = "suppress-maximize-events",

match = { class = ".*" },

suppress_event = "maximize",

})

-- suppressMaximizeRule:set_enabled(false)


-- Fix XWayland drag focus issues on empty/floating popups

hl.window_rule({

name = "fix-xwayland-drags",

match = {

class = "^$",

title = "^$",

xwayland = true,

float = true,

fullscreen = false,

pin = false,

},

no_focus = true,

})


-- Optional layer rule example

-- local overlayLayerRule = hl.layer_rule({

-- name = "no-anim-overlay",

-- match = { namespace = "^my-overlay$" },

-- no_anim = true,

-- })

-- overlayLayerRule:set_enabled(false)


-- Position hyprland-run helper window

hl.window_rule({

name = "move-hyprland-run",

match = { class = "hyprland-run" },

move = "20 monitor_h-120",

float = true,

})

hl.focus(...) only accepts directional strings ("left", "right", "up", "down"), not "next" or "prev", so passing { direction = "next" } or { direction = "prev" } into hl.dsp.focus(...) returns a non-dispatcher/error value to hl.bind(...) on lines 33 and 34 of keybinds.lua. In addition, colors.lua defines your red/black palette (accent1, accent2, accent3, bg) but look_and_feel.lua and input.lua aren't using colors.lua yet—and input.lua currently duplicates the entire look_and_feel.lua config table with cyan/green border colors instead of your ULTRAKILL red theme.
Fix keybinds.lua and Apply Your ULTRAKILL Red Palette
1
Fix Lines 33–34 in configs/keybinds.lua
1 min

Replace the invalid hl.dsp.focus({ direction = "next" }) and hl.dsp.focus({ direction = "prev" }) calls on lines 33–34 of ~/.config/hypr/configs/keybinds.lua with hl.dsp.focus({ direction = "right" }) and hl.dsp.focus({ direction = "left" }) (or remove them if you only want directional arrow focus).
Bash

sed -i '33s/direction = "next"/direction = "right"/' ~/.config/hypr/configs/keybinds.lua
sed -i '34s/direction = "prev"/direction = "left"/' ~/.config/hypr/configs/keybinds.lua
nl -ba ~/.config/hypr/configs/keybinds.lua | sed -n '30,38p'

Verification: Lines 33 and 34 show direction = "right" and direction = "left" with no "next" or "prev".
2
Wire colors.lua Into look_and_feel.lua (ULTRAKILL Red Theme)
1 min

Update ~/.config/hypr/configs/look_and_feel.lua so it pulls accent1, accent2, accent3, and bg from configs.colors for your red borders and dark aesthetic instead of cyan/green values.
Bash

cat << 'EOF' > ~/.config/hypr/configs/look_and_feel.lua
local colors = require("configs.colors")

-- Core visual settings and layouts
hl.config({
    general = {
        gaps_in          = 5,
        gaps_out         = 20,
        border_size      = 2,
        resize_on_border = false,
        allow_tearing    = false,
        layout           = "dwindle",

        col = {
            active_border   = { colors = { colors.accent1, colors.accent2 }, angle = 45 },
            inactive_border = colors.muted,
        },
    },

    decoration = {
        rounding         = 4,
        rounding_power   = 2,
        active_opacity   = 1.0,
        inactive_opacity = 0.96,

        shadow = {
            enabled      = true,
            range        = 12,
            render_power = 3,
            color        = colors.accent2,
        },

        blur = {
            enabled  = true,
            size     = 3,
            passes   = 1,
            vibrancy = 0.1696,
        },
    },

    animations = {
        enabled = true,
    },

    dwindle = {
        preserve_split = true,
    },

    master = {
        new_status = "master",
    },

    scrolling = {
        fullscreen_on_one_column = true,
    },

    misc = {
        force_default_wallpaper = -1,
        disable_hyprland_logo   = false,
    },

    layers = {
        allow_new_top_layers_over_existing_fullscreen = true,
    },
})

-- Bezier curves and spring
hl.curve("easeOutQuint",   { type = "bezier", points = { { 0.23, 1 },    { 0.32, 1 } } })
hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })
hl.curve("linear",         { type = "bezier", points = { { 0, 0 },       { 1, 1 } } })
hl.curve("almostLinear",   { type = "bezier", points = { { 0.5, 0.5 },   { 0.75, 1 } } })
hl.curve("quick",          { type = "bezier", points = { { 0.15, 0 },    { 0.1, 1 } } })
hl.curve("easy",           { type = "spring", mass = 1, stiffness = 238.1191, damping = 24.21279333 })

-- Animation leaves
hl.animation({ leaf = "global",        enabled = true, speed = 10,   bezier = "default" })
hl.animation({ leaf = "border",        enabled = true, speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows",       enabled = true, speed = 4.79, spring = "easy" })
hl.animation({ leaf = "windowsIn",     enabled = true, speed = 4.1,  spring = "easy",         style = "popin 87%" })
hl.animation({ leaf = "windowsOut",    enabled = true, speed = 1.49, bezier = "linear",       style = "popin 87%" })
hl.animation({ leaf = "fadeIn",        enabled = true, speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",       enabled = true, speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade",          enabled = true, speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers",        enabled = true, speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",      enabled = true, speed = 4,    bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true, speed = 1.5,  bezier = "linear",       style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true, speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces",    enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesIn",  enabled = true, speed = 1.21, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "zoomFactor",    enabled = true, speed = 7,    bezier = "quick" })
EOF

Verification: look_and_feel.lua references colors.accent1, colors.accent2, and colors.muted instead of hardcoded cyan/green strings.
3
Reload Hyprland and Verify Zero Errors
30 sec

Run hyprctl reload and check hyprctl configerrors to confirm all modules load cleanly.
Bash

hyprctl reload
hyprctl configerrors

Verification: hyprctl reload outputs ok and hyprctl configerrors returns empty output with no hl.focus or hl.bind errors.
Helpful Video Guides

    Hyprland Configuration Reload & Error Debugging (hyprctl configerrors)

    Hyprland Keybinds & Dispatchers Setup Guide

autostart doesnt work

In Hyprland's Lua API, top-level hl.exec_cmd(...) runs immediately every time the config parses (including reloads), whereas startup-only daemons belong inside an hl.on("hyprland.start", ...) event hook—or you may simply need to re-login / restart Hyprland after fixing the earlier keybinds.lua errors, since hyprctl reload does not re-trigger startup hooks.
Fix and Verify configs/autostart.lua

    Wrap your startup daemons in hl.on("hyprland.start", ...) (and ensure waybar is running now):
    Update ~/.config/hypr/configs/autostart.lua so background services launch cleanly at session start, and also launch any missing daemon immediately in your current session.
    Bash

    cat << 'EOF' > ~/.config/hypr/configs/autostart.lua
    hl.on("hyprland.start", function()
        hl.exec_cmd("waybar")
        hl.exec_cmd("swww-daemon")
        hl.exec_cmd("dunst")
        hl.exec_cmd("wl-paste --type text --watch cliphist store")
    end)
    EOF

        Verification: cat ~/.config/hypr/configs/autostart.lua shows the four hl.exec_cmd calls inside hl.on("hyprland.start", function() ... end).

    Test reloading and check which autostart processes are currently running:
    Bash

    hyprctl reload
    hyprctl configerrors
    pgrep -a "waybar|swww-daemon|dunst|wl-paste"

        Verification: hyprctl configerrors outputs nothing, and pgrep lists which daemons are already active.

    Start any daemon not yet running in your current session, or test a fresh login:
    Because hyprland.start fires when Hyprland initializes, start any missing service manually once for the current session, or exit Hyprland (Super + M or hyprctl dispatch exit) and log back in to verify full autostart from cold boot.
    Bash

    pgrep -x waybar >/dev/null || waybar &
    pgrep -x swww-daemon >/dev/null || swww-daemon &
    pgrep -x dunst >/dev/null || dunst &
    pgrep -f "wl-paste" >/dev/null || wl-paste --type text --watch cliphist store &
    disown

        Verification: After logging out and back into Hyprland, pgrep -a "waybar|swww-daemon|dunst|wl-paste" shows all four processes running automatically.

Helpful Video Guides

    Hyprland Autostart Configuration & Background Daemons Guide

    Debugging Hyprland Config & Startup Services

wallpaper is over here "/home/nigle/Pictures/wallpaper/wallpaper.jpg

To set /home/nigle/Pictures/wallpaper/wallpaper.jpg automatically on login via swww, start swww-daemon in autostart.lua and then run swww img pointing to that exact file path (with a brief pause so the daemon socket is ready).
Configure swww Wallpaper in configs/autostart.lua

    Verify the wallpaper file exists at that path:
    Bash

    ls -lh /home/nigle/Pictures/wallpaper/wallpaper.jpg

        Verification: The command prints the file size and details without No such file or directory.

    Add swww img to ~/.config/hypr/configs/autostart.lua:
    Bash

    cat << 'EOF' > ~/.config/hypr/configs/autostart.lua
    hl.on("hyprland.start", function()
        hl.exec_cmd("waybar")
        hl.exec_cmd("dunst")
        hl.exec_cmd("wl-paste --type text --watch cliphist store")
        hl.exec_cmd("sh -c 'swww-daemon & sleep 0.5 && swww img /home/nigle/Pictures/wallpaper/wallpaper.jpg'")
    end)
    EOF

        Verification: cat ~/.config/hypr/configs/autostart.lua shows the swww img /home/nigle/Pictures/wallpaper/wallpaper.jpg command inside hl.on("hyprland.start", ...).

    Apply the wallpaper immediately in your current session:
    Bash

    pgrep -x swww-daemon >/dev/null || (swww-daemon & sleep 0.5)
    swww img /home/nigle/Pictures/wallpaper/wallpaper.jpg --transition-type fade --transition-duration 1
    hyprctl reload
    hyprctl configerrors

        Verification: Your desktop background updates immediately to /home/nigle/Pictures/wallpaper/wallpaper.jpg (and swww remembers it across daemon restarts), while hyprctl configerrors outputs nothing.

Helpful Video Guides

    Setting Wallpapers on Hyprland with swww (swww-daemon & swww img)

    Hyprland Autostart & Background Services Setup

no background just the default one

If you still see Hyprland's default wallpaper instead of /home/nigle/Pictures/wallpaper/wallpaper.jpg, either swww-daemon isn't running yet, swww hasn't been installed or updated (awww replaced swww on newer Arch packages), or misc.force_default_wallpaper / disable_hyprland_logo in look_and_feel.lua is still drawing Hyprland's default mascot background over the root layer.
Diagnose and Force Your Wallpaper to Display

    Test swww directly in the terminal and check for errors:
    Run swww manually in Kitty to see the exact error message (such as command not found, Socket file not found, or No outputs found).
    Bash

    which swww swww-daemon awww awww-daemon 2>&1
    pgrep -a "swww|awww"
    swww img /home/nigle/Pictures/wallpaper/wallpaper.jpg

        Verification: If swww img succeeds, your wallpaper changes immediately; if it prints an error, read the exact line (e.g., if swww was renamed to awww on your Arch install, use awww-daemon and awww img).

    Disable Hyprland's default mascot wallpaper in configs/look_and_feel.lua and configs/input.lua:
    Both look_and_feel.lua and input.lua currently set force_default_wallpaper = -1 and disable_hyprland_logo = false, which forces Hyprland's built-in anime/mascot wallpaper whenever no external wallpaper layer is active. Set force_default_wallpaper = 0 and disable_hyprland_logo = true in both files:
    Bash

    sed -i 's/force_default_wallpaper = -1/force_default_wallpaper = 0/g' ~/.config/hypr/configs/look_and_feel.lua ~/.config/hypr/configs/input.lua
    sed -i 's/disable_hyprland_logo   = false/disable_hyprland_logo   = true/g' ~/.config/hypr/configs/look_and_feel.lua ~/.config/hypr/configs/input.lua
    hyprctl reload

        Verification: Hyprland's default mascot background disappears immediately (revealing either your swww image or a clean black background).

    Start swww-daemon cleanly in the background and load the image:
    If swww-daemon wasn't running (or died because it ran inside a subshell that exited), launch it detached with nohup or setsid and apply the wallpaper:
    Bash

    pkill -x swww-daemon 2>/dev/null || true
    setsid swww-daemon >/dev/null 2>&1 &
    sleep 0.5
    swww img /home/nigle/Pictures/wallpaper/wallpaper.jpg --transition-type none

        Verification: swww query outputs your monitor name (eDP-1 or similar) and currently displaying: image: /home/nigle/Pictures/wallpaper/wallpaper.jpg.

    Update configs/autostart.lua so it persists across reboots:
    Once step 3 displays your wallpaper, write the working command into ~/.config/hypr/configs/autostart.lua (using awww instead of swww if step 1 showed awww is installed):
    Bash

    cat << 'EOF' > ~/.config/hypr/configs/autostart.lua
    hl.on("hyprland.start", function()
        hl.exec_cmd("waybar")
        hl.exec_cmd("dunst")
        hl.exec_cmd("wl-paste --type text --watch cliphist store")
        hl.exec_cmd("swww-daemon")
        hl.exec_cmd("sleep 0.5 && swww img /home/nigle/Pictures/wallpaper/wallpaper.jpg")
    end)
    EOF
    hyprctl reload
    hyprctl configerrors

        Verification: hyprctl configerrors outputs nothing, and logging out and back into Hyprland loads /home/nigle/Pictures/wallpaper/wallpaper.jpg automatically.

Helpful Video Guides

    Fixing swww Wallpaper Not Showing on Hyprland (swww-daemon & force_default_wallpaper)

    Arch Linux Hyprland swww / awww Wallpaper Setup Guide

ok i want to update my github to my current files

Stage all your updated Lua configuration files in ~/.config/hypr, commit them, and push them to the main branch of your GitHub repository.
Push Updated Configs to GitHub

    Review your modified files and stage everything:
    Bash

    cd ~/.config/hypr
    git status
    git add -A

        Verification: git status lists all updated files (configs/autostart.lua, configs/keybinds.lua, configs/look_and_feel.lua, configs/input.lua, etc.) under Changes to be committed.

    Commit the changes with a descriptive message:
    Bash

    git commit -m "Fix keybinds, autostart, wallpaper, and apply ULTRAKILL red theme"

        Verification: Git outputs a summary of changed files and insertions/deletions with working tree clean.

    Push the commit to GitHub:
    Bash

    git push origin main

    (If GitHub rejects the push because the remote repo has an initial commit or README that isn't on your local branch, run git pull --rebase origin main first, then git push origin main.)

        Verification: Refreshing [https://github.com/Butter-restart/hyprland-lua-config](https://github.com/Butter-restart/hyprland-lua-config) in your browser shows the latest commit message and updated .lua files.

Okk I need you to make me a read me file for this repo telling people how to install it....system requirement...pre install requirements etc....but you need to style it to the way i text I will send you an example read me I made

Send it over whenever you're ready! Paste the example README you made right here, and I'll match your exact style, tone, and formatting for your Hyprland Lua config repo (covering system requirements, pre-install packages, installation steps, and keybinds).

# ALRRRIGGGGTTT!!!


so I put a "Tess" banner at the top, kept a ghost logo (`ghost.txt`) cuz like why not, and set up sectioned boxes with red keys, progress bars, and pacman colors at the bottom.


## Peeeewop


Took me like an hour but I like how it looks

<img width="1545" height="926" alt="Fastfetchimg" src="https://github.com/user-attachments/assets/aeaf23de-a925-4c1f-aa94-85b2f03ded5f" />




## SO YOU WANNA USE THIS EH


Warning: Don’t blindly use my settings unless you know what that entails. Use at your own risk!

drop the files into `~/.config/fastfetch/`:

if you dont have that directory (peasant)

then


```bash

mkdir -p ~/.config/fastfetch

cp config.jsonc ghost.txt DESCRIPTION.txt ~/.config/fastfetch/

```


then run:


```bash

fastfetch

```


## notes / things to keep in mind


-You need a linux based os

    you'll want a nerd font set in your terminal or some of the icons/lines will look like boxes.
    if you swap the logo in `config.jsonc`, keep the path pointing to `~/.config/fastfetch/...` so it finds the file no matter where you run `fastfetch` from.

Markdown

# ALRRRIGGGGTTT!!!

so I set up a modular Hyprland config in pure Lua (`hyprland.lua` + `configs/`), went with an ULTRAKILL blood-red and pitch-black theme because why not, and split everything into clean files so it doesn't turn into a 500-line nightmare.

## Peeeewop

Took a bit of wrestling with Lua syntax and `hyprctl configerrors`, but everything works now—borders, keybinds, brightness/volume keys, clipboard history, and `swww` wallpaper on boot.

*(drop a screenshot of your rice right here once you take one)*

## WHAT YOU NEED FIRST (system & pre-install requirements)

- **OS:** Arch Linux (or any Arch-based distro running Wayland)
- **Hyprland:** Make sure you're on a recent Hyprland build that supports the Lua config API (`0.57+` / Lua stubs in `/usr/share/hypr/stubs/`)
- **Nerd Font:** Install a Nerd Font (like `ttf-jetbrains-mono-nerd`) or your bar and rofi icons will look like sad little boxes

Install all the packages this config actually calls so nothing silently breaks:

```bash
sudo pacman -S --needed hyprland kitty waybar swww dunst rofi-wayland brightnessctl wireplumber grim slurp wl-clipboard cliphist hyprpicker hyprlock nautilus firefox pavucontrol blueman network-manager-applet
```
Took a bit of wrestling with Lua syntax and `hyprctl configerrors`, but everything works now—borders, keybinds, brightness/volume keys, clipboard history, and `swww` wallpaper on boot.
Conversation with Gemini

The error banner on your screen points to three exact issues in your Lua configs: autostart.lua calls a nonexistent load_module function on line 29, hl.focus(...) only accepts "left", "right", "up", or "down" (not "next" or "prev"), and line 33 of keybinds.lua passes a non-dispatcher / nil value to hl.bind(...) instead of a dispatcher like hl.dsp.window.close() or a Lua function.
Fix autostart.lua and keybinds.lua
1
Remove load_module From configs/autostart.lua
1 min

Open ~/.config/hypr/configs/autostart.lua (around line 29) and remove or replace any load_module(...) call with standard Lua require(...) or hl.exec_cmd(...).
Bash

nl -ba ~/.config/hypr/configs/autostart.lua | sed -n '20,35p'

Replace the offending line (or rewrite autostart.lua cleanly with hl.exec_cmd(...) for your bar/wallpaper/clipboard helpers):
Bash

cat << 'EOF' > ~/.config/hypr/configs/autostart.lua
hl.exec_cmd("waybar")
hl.exec_cmd("swww-daemon")
hl.exec_cmd("dunst")
hl.exec_cmd("wl-paste --type text --watch cliphist store")
EOF

Verification: Running hyprctl reload && hyprctl configerrors no longer shows attempt to call a nil value (global 'load_module').
2
Fix hl.focus Directions and hl.bind Dispatchers in configs/keybinds.lua
1 min

Inspect lines 25–40 of ~/.config/hypr/configs/keybinds.lua to see where "next", "prev", and line 33's hl.bind sit.
Bash

nl -ba ~/.config/hypr/configs/keybinds.lua | sed -n '25,40p'

Change any hl.focus("next") / hl.focus("prev") calls to "left", "right", "up", or "down", and ensure every hl.bind(...) receives a valid dispatcher such as hl.dsp.window.close() or function() ... end:
Lua

hl.bind("SUPER + C", hl.dsp.window.close())
hl.bind("SUPER + left", hl.focus("left"))
hl.bind("SUPER + right", hl.focus("right"))
hl.bind("SUPER + up", hl.focus("up"))
hl.bind("SUPER + down", hl.focus("down"))

Verification: Run hyprctl reload && hyprctl configerrors — the errors on keybinds.lua line 33 and the invalid hl.focus directions disappear.
3
Check Any Remaining Error Beyond (1 more...)
30 sec

The banner ends with (1 more...), so check the full output of hyprctl configerrors after reloading to catch that last item.
Bash

hyprctl reload
hyprctl configerrors

Verification: hyprctl configerrors prints nothing (zero remaining errors) and the red error banner disappears from your screen.
Helpful Video Guides

    Debugging Hyprland Config Errors with hyprctl configerrors

    Hyprland Keybinds & Dispatchers Setup Guide

how do I upload my config files to github so you can see them better

Push your ~/.config/hypr folder (and any related config folders) to a GitHub repository under your Butter-restart account using git in the terminal—or paste the specific files directly into chat if you prefer not to create a repo.
1. Create a Repository and Push ~/.config/hypr via Git
1
Create a New Repository on GitHub
1 min

Sign in to GitHub (Butter-restart), create a new repository (for example hyprland-lua-config), and copy its HTTPS or SSH remote URL.
Verification: GitHub displays the empty repository page with a clone URL like [https://github.com/Butter-restart/hyprland-lua-config.git](https://github.com/Butter-restart/hyprland-lua-config.git).
2
Initialize Git and Commit Your Hyprland Configs
1 min

Open Kitty and initialize a Git repository inside ~/.config/hypr, then stage and commit your files.
Bash

cd ~/.config/hypr
git init -b main
git config user.name "Butter-restart"
git config user.email "your-github-email@example.com"
git add .
git commit -m "Add modular Hyprland Lua configs"

Verification: git status reports nothing to commit, working tree clean on branch main.
3
Connect the Remote and Push
1 min

Add your GitHub repository as origin and push your main branch (if prompted for a password over HTTPS, use a GitHub Personal Access Token or switch to SSH keys).
Bash

git remote add origin https://github.com/Butter-restart/hyprland-lua-config.git
git push -u origin main

Verification: Refreshing your GitHub repository page in the browser shows hyprland.lua and configs/.
2. Alternative: Dump Your Config Files Directly in Terminal

If you want to paste the exact contents straight into chat without setting up a repo or token right now, print the files with line numbers:
Bash

head -n 200 ~/.config/hypr/hyprland.lua ~/.config/hypr/configs/*.lua

    Verification: Your terminal prints each file path followed by its exact lines so you can copy-paste them cleanly.

Helpful Video Guides

    Git & GitHub Crash Course: Init, Commit, Push Existing Project

    Setting Up GitHub SSH Keys on Linux (Arch)

[nigle@archlinux hypr]$ cd ~/.config/hypr

git init -b main

git config user.name "Butter-restart"

git config user.email nihalnoushad262@gmail.com

git add .

git commit -m "Add modular Hyprland Lua configs"

warning: re-init: ignored --initial-branch=main

Reinitialized existing Git repository in /home/nigle/.config/hypr/.git/

On branch main

nothing to commit, working tree clean

[nigle@archlinux hypr]$ git remote add origin https://github.com/Butter-restart/hyprland-lua-config.git

git push -u origin main

error: remote origin already exists.

remote: Repository not found.

fatal: repository 'https://github.com/Butter-restart/hyprland-lua-config.git/' not found

[nigle@archlinux hypr]$ ^C

[nigle@archlinux hypr]$

git push failed because the repository [https://github.com/Butter-restart/hyprland-lua-config.git](https://github.com/Butter-restart/hyprland-lua-config.git) hasn't been created on GitHub yet (Repository not found), and origin was already set earlier (remote origin already exists). Also note that ~/.config/hypr was already a Git repo (Reinitialized existing Git repository), which is why git commit said nothing to commit, working tree clean.
Fix the Remote and Push to GitHub
1
Create the Repository on GitHub
1 min

Go to [https://github.com/new](https://github.com/new) while signed in as Butter-restart, name the repository hyprland-lua-config (keep it empty—do not initialize with a README or .gitignore), and click Create repository.
Verification: GitHub opens the repository setup page showing [https://github.com/Butter-restart/hyprland-lua-config.git](https://github.com/Butter-restart/hyprland-lua-config.git).
2
Update the Existing origin Remote URL
20 sec

Since origin already exists from a previous attempt, use git remote set-url instead of git remote add.
Bash

git remote set-url origin https://github.com/Butter-restart/hyprland-lua-config.git
git remote -v

Verification: git remote -v displays origin pointing to [https://github.com/Butter-restart/hyprland-lua-config.git](https://github.com/Butter-restart/hyprland-lua-config.git) for both fetch and push.
3
Push Your Committed Configs to main
1 min

Ensure your files are staged/committed and push main to GitHub (if Git prompts for credentials, enter your GitHub username and a Personal Access Token rather than your account password).
Bash

git status
git push -u origin main

Verification: The push completes without Repository not found and refreshing [https://github.com/Butter-restart/hyprland-lua-config](https://github.com/Butter-restart/hyprland-lua-config) shows hyprland.lua and configs/.
Helpful Video Guides

    Fixing remote origin already exists & Pushing to GitHub

    Creating a GitHub Repository & Pushing Existing Code

https://github.com/Butter-restart/hyprland-lua-config

I wasn't able to access that GitHub repository directly. If you still want an answer based on the repository you shared, you can paste the contents of your Lua config files here (or the output of hyprctl configerrors), and I'll help debug and fix them based on that.
Paste Your Config Files Directly in Terminal

If you want to grab everything cleanly without leaving your terminal, print your Lua files and current errors in one go:
Bash

hyprctl configerrors
head -n 200 ~/.config/hypr/hyprland.lua ~/.config/hypr/configs/*.lua

    Verification: Your terminal prints the exact lines and error messages so you can copy and paste them directly into this chat.

Helpful Video Guides

    Debugging Hyprland Config Errors with hyprctl configerrors

    Hyprland Configuration Setup & Keybinds Troubleshooting

is there anyway for you to view it

GitHub blocks direct page scraping on repository pages, or the repository is set to Private (which returns a fetch error without a login). If the repository is public, I can read the direct raw.githubusercontent.com file links once you give me the exact file paths—or you can copy all your files to the clipboard in a single terminal command and paste them here.
1. Copy All Config Files to Your Clipboard in One Command

Since you already have wl-clipboard (wl-copy) installed, pipe all your Lua files and current errors directly to your clipboard and press Ctrl + V in this chat:
Bash

{ hyprctl configerrors; head -n 200 ~/.config/hypr/hyprland.lua ~/.config/hypr/configs/*.lua; } | wl-copy

    Verification: Pressing Ctrl + V in the chat box pastes every file header, line of code, and error message at once.

2. Alternatively: Share Direct Raw GitHub Links (Public Repos Only)

If [https://github.com/Butter-restart/hyprland-lua-config](https://github.com/Butter-restart/hyprland-lua-config) is set to Public (check Settings > General > Danger Zone > Change repository visibility on GitHub), paste the direct raw.githubusercontent.com URLs for each file on branch main:

    [https://raw.githubusercontent.com/Butter-restart/hyprland-lua-config/main/hyprland.lua](https://raw.githubusercontent.com/Butter-restart/hyprland-lua-config/main/hyprland.lua)

    [https://raw.githubusercontent.com/Butter-restart/hyprland-lua-config/main/configs/colors.lua](https://raw.githubusercontent.com/Butter-restart/hyprland-lua-config/main/configs/colors.lua)

    [https://raw.githubusercontent.com/Butter-restart/hyprland-lua-config/main/configs/look_and_feel.lua](https://raw.githubusercontent.com/Butter-restart/hyprland-lua-config/main/configs/look_and_feel.lua)

    [https://raw.githubusercontent.com/Butter-restart/hyprland-lua-config/main/configs/keybinds.lua](https://raw.githubusercontent.com/Butter-restart/hyprland-lua-config/main/configs/keybinds.lua)

    [https://raw.githubusercontent.com/Butter-restart/hyprland-lua-config/main/configs/autostart.lua](https://raw.githubusercontent.com/Butter-restart/hyprland-lua-config/main/configs/autostart.lua)

    [https://raw.githubusercontent.com/Butter-restart/hyprland-lua-config/main/configs/monitors.lua](https://raw.githubusercontent.com/Butter-restart/hyprland-lua-config/main/configs/monitors.lua)

Helpful Video Guides

    Using wl-copy & wl-paste on Wayland / Hyprland

    Changing GitHub Repository Visibility (Private vs Public)

=[C]:-1: hl.focus: invalid direction "next" (expected left/right/up/down)

/home/nigle/.config/hypr/configs/keybinds.lua:33: hl.bind: expected a dispatcher (e.g. hl.dsp.window.close()) or a lua function

=[C]:-1: hl.focus: invalid direction "prev" (expected left/right/up/down)

/home/nigle/.config/hypr/configs/keybinds.lua:34: hl.bind: expected a dispatcher (e.g. hl.dsp.window.close()) or a lua function


==> /home/nigle/.config/hypr/hyprland.lua <==

-- Main Hyprland 0.57 Lua configuration entry point

-- Modular layout under ~/.config/hypr/configs/


local config_dir = (os.getenv("XDG_CONFIG_HOME") or (os.getenv("HOME") .. "/.config")) .. "/hypr"

package.path = package.path .. ";" .. config_dir .. "/?.lua;" .. config_dir .. "/?/init.lua"


-- Core modifier and default application definitions

mainMod = "SUPER"

terminal = "kitty"

fileManager = "nautilus"

browser = "firefox"

menu = "rofi -show drun -show-icons"

runMenu = "rofi -show run"

windowSwitcher = "rofi -show window"

screenshotCmd = "grim -g \"$(slurp)\" - | wl-copy"

fullScreenShot = "grim - | wl-copy"

colorPickerCmd = "hyprpicker -a"

lockCmd = "hyprlock"

audioMixer = "pavucontrol"

bluetoothGui = "blueman-manager"

networkGui = "nm-connection-editor"

themeManager = "nwg-look"

displayManager = "nwg-displays"


-- Helper to safely require optional or split modules

local function load_module(mod_name, required)

local ok, err = pcall(require, mod_name)

if not ok then

local msg = string.format("Failed loading '%s': %s", mod_name, tostring(err))

if hl and hl.exec_cmd then

hl.exec_cmd("notify-send -u critical 'Hyprland Lua Config Error' " .. string.format("%q", msg))

end

if required then

error(msg)

end

end

end


-- Load core configuration modules in dependency order

load_module("configs.monitors", true)

load_module("configs.autostart", true)

load_module("configs.look_and_feel", true)

load_module("configs.input", true)

load_module("configs.keybinds", true)

load_module("configs.rules", true)


==> /home/nigle/.config/hypr/configs/autostart.lua <==

hl.exec_cmd("waybar")

hl.exec_cmd("swww-daemon")

hl.exec_cmd("dunst")

hl.exec_cmd("wl-paste --type text --watch cliphist store")


==> /home/nigle/.config/hypr/configs/colors.lua <==

return {

bg = "rgba(10, 10, 12, 0.92)",

fg = "rgba(245, 245, 245, 1.0)",

accent1 = "rgba(220, 38, 38, 0.98)",

accent2 = "rgba(185, 28, 28, 0.98)",

accent3 = "rgba(239, 68, 68, 0.98)",

muted = "rgba(39, 39, 42, 0.75)",

}


==> /home/nigle/.config/hypr/configs/input.lua <==

-- Core visual settings and layouts

hl.config({

general = {

gaps_in = 5,

gaps_out = 20,

border_size = 2,

resize_on_border = false,

allow_tearing = false,

layout = "dwindle",


col = {

active_border = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },

inactive_border = "rgba(595959aa)",

},

},


decoration = {

rounding = 10,

rounding_power = 2,

active_opacity = 1.0,

inactive_opacity = 1.0,


shadow = {

enabled = true,

range = 4,

render_power = 3,

color = 0xee1a1a1a,

},


blur = {

enabled = true,

size = 3,

passes = 1,

vibrancy = 0.1696,

},

},


animations = {

enabled = true,

},


dwindle = {

preserve_split = true,

},


master = {

new_status = "master",

},


scrolling = {

fullscreen_on_one_column = true,

},


misc = {

force_default_wallpaper = -1,

disable_hyprland_logo = false,

},


layers = {

allow_new_top_layers_over_existing_fullscreen = true,

},

})


-- Bezier curves and spring

hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })

hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })

hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })

hl.curve("almostLinear", { type = "bezier", points = { { 0.5, 0.5 }, { 0.75, 1 } } })

hl.curve("quick", { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })

hl.curve("easy", { type = "spring", mass = 1, stiffness = 238.1191, damping = 24.21279333 })


-- Animation leaves

hl.animation({ leaf = "global", enabled = true, speed = 10, bezier = "default" })

hl.animation({ leaf = "border", enabled = true, speed = 5.39, bezier = "easeOutQuint" })

hl.animation({ leaf = "windows", enabled = true, speed = 4.79, spring = "easy" })

hl.animation({ leaf = "windowsIn", enabled = true, speed = 4.1, spring = "easy", style = "popin 87%" })

hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.49, bezier = "linear", style = "popin 87%" })

hl.animation({ leaf = "fadeIn", enabled = true, speed = 1.73, bezier = "almostLinear" })

hl.animation({ leaf = "fadeOut", enabled = true, speed = 1.46, bezier = "almostLinear" })

hl.animation({ leaf = "fade", enabled = true, speed = 3.03, bezier = "quick" })

hl.animation({ leaf = "layers", enabled = true, speed = 3.81, bezier = "easeOutQuint" })

hl.animation({ leaf = "layersIn", enabled = true, speed = 4, bezier = "easeOutQuint", style = "fade" })

hl.animation({ leaf = "layersOut", enabled = true, speed = 1.5, bezier = "linear", style = "fade" })

hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 1.79, bezier = "almostLinear" })

hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })

hl.animation({ leaf = "workspaces", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })

hl.animation({ leaf = "workspacesIn", enabled = true, speed = 1.21, bezier = "almostLinear", style = "fade" })

hl.animation({ leaf = "workspacesOut", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })

hl.animation({ leaf = "zoomFactor", enabled = true, speed = 7, bezier = "quick" })


==> /home/nigle/.config/hypr/configs/keybinds.lua <==

local focuslockFlag = (os.getenv("XDG_RUNTIME_DIR") or "/tmp") .. "/hypr-focuslock"

local focuslocked = io.open(focuslockFlag, "r") ~= nil

local focuslockToggle = hl.dsp.exec_cmd(

'f="' .. focuslockFlag .. '"; if [ -e "$f" ]; then rm "$f"; else touch "$f"; fi; hyprctl reload'

)


hl.bind(mainMod .. " + SHIFT + X", focuslockToggle)

hl.define_submap("focuslock", function()

hl.bind(mainMod .. " + SHIFT + X", focuslockToggle)

end)


hl.on("config.reloaded", function()

hl.dispatch(hl.dsp.submap(focuslocked and "focuslock" or "reset"))

end)



-- Application launch binds

hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal))

hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))

hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser))

hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu))


-- Window & session management

local closeWindowBind = hl.bind(mainMod .. " + C", hl.dsp.window.close())

-- closeWindowBind:set_enabled(false)


hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))

hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))

hl.bind(mainMod .. " + SHIFT + V", hl.dsp.exec_cmd("hyprctl dispatch workspaceopt allfloat"))

hl.bind(mainMod .. " + ALT + V", hl.dsp.exec_cmd("cliphist list | rofi -dmenu -p 'Clipboard' | cliphist decode | wl-copy"))

hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())

hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))

hl.bind("ALT + Tab", hl.dsp.focus({ direction = "next" }), { repeating = true })

hl.bind("ALT + SHIFT + Tab", hl.dsp.focus({ direction = "prev" }), { repeating = true })


-- Fullscreen binds (0 = true fullscreen, 1 = maximized with bar/gaps)

hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = 0 }))

hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen({ mode = 1 }))


-- Focus movement with arrow keys

hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))

hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))

hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))

hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))


-- Workspaces 1-10 (0 = workspace 10)

for i = 1, 10 do

local key = i % 10

hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))

hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))

end


-- Scratchpad special workspace

hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))

hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))


-- Scroll & mouse drag/resize binds

hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))

hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })

hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })


-- Audio and brightness hardware keys

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })

hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { locked = true, repeating = true })

hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true, repeating = true })

hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true, repeating = true })

hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })

hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })


-- Media playback keys (requires playerctl)

hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })

hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })

hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })

hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })


==> /home/nigle/.config/hypr/configs/look_and_feel.lua <==

-- Core visual settings and layouts

hl.config({

general = {

gaps_in = 5,

gaps_out = 20,

border_size = 2,

resize_on_border = false,

allow_tearing = false,

layout = "dwindle",


col = {

active_border = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },

inactive_border = "rgba(595959aa)",

},

},


decoration = {

rounding = 10,

rounding_power = 2,

active_opacity = 1.0,

inactive_opacity = 1.0,


shadow = {

enabled = true,

range = 4,

render_power = 3,

color = 0xee1a1a1a,

},


blur = {

enabled = true,

size = 3,

passes = 1,

vibrancy = 0.1696,

},

},


animations = {

enabled = true,

},


dwindle = {

preserve_split = true,

},


master = {

new_status = "master",

},


scrolling = {

fullscreen_on_one_column = true,

},


misc = {

force_default_wallpaper = -1,

disable_hyprland_logo = false,

},


layers = {

allow_new_top_layers_over_existing_fullscreen = true,

},

})


-- Bezier curves and spring

hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })

hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })

hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })

hl.curve("almostLinear", { type = "bezier", points = { { 0.5, 0.5 }, { 0.75, 1 } } })

hl.curve("quick", { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })

hl.curve("easy", { type = "spring", mass = 1, stiffness = 238.1191, damping = 24.21279333 })


-- Animation leaves

hl.animation({ leaf = "global", enabled = true, speed = 10, bezier = "default" })

hl.animation({ leaf = "border", enabled = true, speed = 5.39, bezier = "easeOutQuint" })

hl.animation({ leaf = "windows", enabled = true, speed = 4.79, spring = "easy" })

hl.animation({ leaf = "windowsIn", enabled = true, speed = 4.1, spring = "easy", style = "popin 87%" })

hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.49, bezier = "linear", style = "popin 87%" })

hl.animation({ leaf = "fadeIn", enabled = true, speed = 1.73, bezier = "almostLinear" })

hl.animation({ leaf = "fadeOut", enabled = true, speed = 1.46, bezier = "almostLinear" })

hl.animation({ leaf = "fade", enabled = true, speed = 3.03, bezier = "quick" })

hl.animation({ leaf = "layers", enabled = true, speed = 3.81, bezier = "easeOutQuint" })

hl.animation({ leaf = "layersIn", enabled = true, speed = 4, bezier = "easeOutQuint", style = "fade" })

hl.animation({ leaf = "layersOut", enabled = true, speed = 1.5, bezier = "linear", style = "fade" })

hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 1.79, bezier = "almostLinear" })

hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })

hl.animation({ leaf = "workspaces", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })

hl.animation({ leaf = "workspacesIn", enabled = true, speed = 1.21, bezier = "almostLinear", style = "fade" })

hl.animation({ leaf = "workspacesOut", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })

hl.animation({ leaf = "zoomFactor", enabled = true, speed = 7, bezier = "quick" })


==> /home/nigle/.config/hypr/configs/monitors.lua <==

-- Monitor configuration with native 100% scaling by default

-- Run `hyprctl monitors` to inspect exact connector names (e.g., eDP-1, DP-1, HDMI-A-1)


local primary_output = "" -- Leave empty for auto/all, or set e.g. "eDP-1"

local primary_mode = "preferred" -- Or explicit e.g. "1920x1080@120" or "2560x1440@165"

local primary_pos = "auto" -- Or explicit coordinates e.g. "0x0"

local primary_scale = 1 -- 1 = native 100% scale (prevents oversized UI windows)


hl.monitor({

output = primary_output,

mode = primary_mode,

position = primary_pos,

scale = primary_scale,

})


-- Fallback rule for any additional connected external display

hl.monitor({

output = "desc:*",

mode = "preferred",

position = "auto-right",

scale = 1,

})


hl.config({

xwayland = {

-- Forces XWayland clients to render unscaled and let Hyprland scale cleanly

force_zero_scaling = true,

},

cursor = {

no_hardware_cursors = false,

hide_on_key_press = true,

inactive_timeout = 10,

warp_on_change_workspace = 1,

},

})


==> /home/nigle/.config/hypr/configs/rules.lua <==

-- Optional smart gaps / no gaps when alone (uncomment to enable)

-- hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })

-- hl.workspace_rule({ workspace = "f[1]", gaps_out = 0, gaps_in = 0 })

-- hl.window_rule({

-- name = "no-gaps-wtv1",

-- match = { float = false, workspace = "w[tv1]" },

-- border_size = 0,

-- rounding = 0,

-- })

-- hl.window_rule({

-- name = "no-gaps-f1",

-- match = { float = false, workspace = "f[1]" },

-- border_size = 0,

-- rounding = 0,

-- })


-- Ignore maximize events from windows

local suppressMaximizeRule = hl.window_rule({

name = "suppress-maximize-events",

match = { class = ".*" },

suppress_event = "maximize",

})

-- suppressMaximizeRule:set_enabled(false)


-- Fix XWayland drag focus issues on empty/floating popups

hl.window_rule({

name = "fix-xwayland-drags",

match = {

class = "^$",

title = "^$",

xwayland = true,

float = true,

fullscreen = false,

pin = false,

},

no_focus = true,

})


-- Optional layer rule example

-- local overlayLayerRule = hl.layer_rule({

-- name = "no-anim-overlay",

-- match = { namespace = "^my-overlay$" },

-- no_anim = true,

-- })

-- overlayLayerRule:set_enabled(false)


-- Position hyprland-run helper window

hl.window_rule({

name = "move-hyprland-run",

match = { class = "hyprland-run" },

move = "20 monitor_h-120",

float = true,

})

hl.focus(...) only accepts directional strings ("left", "right", "up", "down"), not "next" or "prev", so passing { direction = "next" } or { direction = "prev" } into hl.dsp.focus(...) returns a non-dispatcher/error value to hl.bind(...) on lines 33 and 34 of keybinds.lua. In addition, colors.lua defines your red/black palette (accent1, accent2, accent3, bg) but look_and_feel.lua and input.lua aren't using colors.lua yet—and input.lua currently duplicates the entire look_and_feel.lua config table with cyan/green border colors instead of your ULTRAKILL red theme.
Fix keybinds.lua and Apply Your ULTRAKILL Red Palette
1
Fix Lines 33–34 in configs/keybinds.lua
1 min

Replace the invalid hl.dsp.focus({ direction = "next" }) and hl.dsp.focus({ direction = "prev" }) calls on lines 33–34 of ~/.config/hypr/configs/keybinds.lua with hl.dsp.focus({ direction = "right" }) and hl.dsp.focus({ direction = "left" }) (or remove them if you only want directional arrow focus).
Bash

sed -i '33s/direction = "next"/direction = "right"/' ~/.config/hypr/configs/keybinds.lua
sed -i '34s/direction = "prev"/direction = "left"/' ~/.config/hypr/configs/keybinds.lua
nl -ba ~/.config/hypr/configs/keybinds.lua | sed -n '30,38p'

Verification: Lines 33 and 34 show direction = "right" and direction = "left" with no "next" or "prev".
2
Wire colors.lua Into look_and_feel.lua (ULTRAKILL Red Theme)
1 min

Update ~/.config/hypr/configs/look_and_feel.lua so it pulls accent1, accent2, accent3, and bg from configs.colors for your red borders and dark aesthetic instead of cyan/green values.
Bash

cat << 'EOF' > ~/.config/hypr/configs/look_and_feel.lua
local colors = require("configs.colors")

-- Core visual settings and layouts
hl.config({
    general = {
        gaps_in          = 5,
        gaps_out         = 20,
        border_size      = 2,
        resize_on_border = false,
        allow_tearing    = false,
        layout           = "dwindle",

        col = {
            active_border   = { colors = { colors.accent1, colors.accent2 }, angle = 45 },
            inactive_border = colors.muted,
        },
    },

    decoration = {
        rounding         = 4,
        rounding_power   = 2,
        active_opacity   = 1.0,
        inactive_opacity = 0.96,

        shadow = {
            enabled      = true,
            range        = 12,
            render_power = 3,
            color        = colors.accent2,
        },

        blur = {
            enabled  = true,
            size     = 3,
            passes   = 1,
            vibrancy = 0.1696,
        },
    },

    animations = {
        enabled = true,
    },

    dwindle = {
        preserve_split = true,
    },

    master = {
        new_status = "master",
    },

    scrolling = {
        fullscreen_on_one_column = true,
    },

    misc = {
        force_default_wallpaper = -1,
        disable_hyprland_logo   = false,
    },

    layers = {
        allow_new_top_layers_over_existing_fullscreen = true,
    },
})

-- Bezier curves and spring
hl.curve("easeOutQuint",   { type = "bezier", points = { { 0.23, 1 },    { 0.32, 1 } } })
hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })
hl.curve("linear",         { type = "bezier", points = { { 0, 0 },       { 1, 1 } } })
hl.curve("almostLinear",   { type = "bezier", points = { { 0.5, 0.5 },   { 0.75, 1 } } })
hl.curve("quick",          { type = "bezier", points = { { 0.15, 0 },    { 0.1, 1 } } })
hl.curve("easy",           { type = "spring", mass = 1, stiffness = 238.1191, damping = 24.21279333 })

-- Animation leaves
hl.animation({ leaf = "global",        enabled = true, speed = 10,   bezier = "default" })
hl.animation({ leaf = "border",        enabled = true, speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows",       enabled = true, speed = 4.79, spring = "easy" })
hl.animation({ leaf = "windowsIn",     enabled = true, speed = 4.1,  spring = "easy",         style = "popin 87%" })
hl.animation({ leaf = "windowsOut",    enabled = true, speed = 1.49, bezier = "linear",       style = "popin 87%" })
hl.animation({ leaf = "fadeIn",        enabled = true, speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",       enabled = true, speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade",          enabled = true, speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers",        enabled = true, speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",      enabled = true, speed = 4,    bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true, speed = 1.5,  bezier = "linear",       style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true, speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces",    enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesIn",  enabled = true, speed = 1.21, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "zoomFactor",    enabled = true, speed = 7,    bezier = "quick" })
EOF

Verification: look_and_feel.lua references colors.accent1, colors.accent2, and colors.muted instead of hardcoded cyan/green strings.
3
Reload Hyprland and Verify Zero Errors
30 sec

Run hyprctl reload and check hyprctl configerrors to confirm all modules load cleanly.
Bash

hyprctl reload
hyprctl configerrors

Verification: hyprctl reload outputs ok and hyprctl configerrors returns empty output with no hl.focus or hl.bind errors.
Helpful Video Guides

    Hyprland Configuration Reload & Error Debugging (hyprctl configerrors)

    Hyprland Keybinds & Dispatchers Setup Guide

autostart doesnt work

In Hyprland's Lua API, top-level hl.exec_cmd(...) runs immediately every time the config parses (including reloads), whereas startup-only daemons belong inside an hl.on("hyprland.start", ...) event hook—or you may simply need to re-login / restart Hyprland after fixing the earlier keybinds.lua errors, since hyprctl reload does not re-trigger startup hooks.
Fix and Verify configs/autostart.lua

    Wrap your startup daemons in hl.on("hyprland.start", ...) (and ensure waybar is running now):
    Update ~/.config/hypr/configs/autostart.lua so background services launch cleanly at session start, and also launch any missing daemon immediately in your current session.
    Bash

    cat << 'EOF' > ~/.config/hypr/configs/autostart.lua
    hl.on("hyprland.start", function()
        hl.exec_cmd("waybar")
        hl.exec_cmd("swww-daemon")
        hl.exec_cmd("dunst")
        hl.exec_cmd("wl-paste --type text --watch cliphist store")
    end)
    EOF

        Verification: cat ~/.config/hypr/configs/autostart.lua shows the four hl.exec_cmd calls inside hl.on("hyprland.start", function() ... end).

    Test reloading and check which autostart processes are currently running:
    Bash

    hyprctl reload
    hyprctl configerrors
    pgrep -a "waybar|swww-daemon|dunst|wl-paste"

        Verification: hyprctl configerrors outputs nothing, and pgrep lists which daemons are already active.

    Start any daemon not yet running in your current session, or test a fresh login:
    Because hyprland.start fires when Hyprland initializes, start any missing service manually once for the current session, or exit Hyprland (Super + M or hyprctl dispatch exit) and log back in to verify full autostart from cold boot.
    Bash

    pgrep -x waybar >/dev/null || waybar &
    pgrep -x swww-daemon >/dev/null || swww-daemon &
    pgrep -x dunst >/dev/null || dunst &
    pgrep -f "wl-paste" >/dev/null || wl-paste --type text --watch cliphist store &
    disown

        Verification: After logging out and back into Hyprland, pgrep -a "waybar|swww-daemon|dunst|wl-paste" shows all four processes running automatically.

Helpful Video Guides

    Hyprland Autostart Configuration & Background Daemons Guide

    Debugging Hyprland Config & Startup Services

wallpaper is over here "/home/nigle/Pictures/wallpaper/wallpaper.jpg

To set /home/nigle/Pictures/wallpaper/wallpaper.jpg automatically on login via swww, start swww-daemon in autostart.lua and then run swww img pointing to that exact file path (with a brief pause so the daemon socket is ready).
Configure swww Wallpaper in configs/autostart.lua

    Verify the wallpaper file exists at that path:
    Bash

    ls -lh /home/nigle/Pictures/wallpaper/wallpaper.jpg

        Verification: The command prints the file size and details without No such file or directory.

    Add swww img to ~/.config/hypr/configs/autostart.lua:
    Bash

    cat << 'EOF' > ~/.config/hypr/configs/autostart.lua
    hl.on("hyprland.start", function()
        hl.exec_cmd("waybar")
        hl.exec_cmd("dunst")
        hl.exec_cmd("wl-paste --type text --watch cliphist store")
        hl.exec_cmd("sh -c 'swww-daemon & sleep 0.5 && swww img /home/nigle/Pictures/wallpaper/wallpaper.jpg'")
    end)
    EOF

        Verification: cat ~/.config/hypr/configs/autostart.lua shows the swww img /home/nigle/Pictures/wallpaper/wallpaper.jpg command inside hl.on("hyprland.start", ...).

    Apply the wallpaper immediately in your current session:
    Bash

    pgrep -x swww-daemon >/dev/null || (swww-daemon & sleep 0.5)
    swww img /home/nigle/Pictures/wallpaper/wallpaper.jpg --transition-type fade --transition-duration 1
    hyprctl reload
    hyprctl configerrors

        Verification: Your desktop background updates immediately to /home/nigle/Pictures/wallpaper/wallpaper.jpg (and swww remembers it across daemon restarts), while hyprctl configerrors outputs nothing.

Helpful Video Guides

    Setting Wallpapers on Hyprland with swww (swww-daemon & swww img)

    Hyprland Autostart & Background Services Setup

no background just the default one

If you still see Hyprland's default wallpaper instead of /home/nigle/Pictures/wallpaper/wallpaper.jpg, either swww-daemon isn't running yet, swww hasn't been installed or updated (awww replaced swww on newer Arch packages), or misc.force_default_wallpaper / disable_hyprland_logo in look_and_feel.lua is still drawing Hyprland's default mascot background over the root layer.
Diagnose and Force Your Wallpaper to Display

    Test swww directly in the terminal and check for errors:
    Run swww manually in Kitty to see the exact error message (such as command not found, Socket file not found, or No outputs found).
    Bash

    which swww swww-daemon awww awww-daemon 2>&1
    pgrep -a "swww|awww"
    swww img /home/nigle/Pictures/wallpaper/wallpaper.jpg

        Verification: If swww img succeeds, your wallpaper changes immediately; if it prints an error, read the exact line (e.g., if swww was renamed to awww on your Arch install, use awww-daemon and awww img).

    Disable Hyprland's default mascot wallpaper in configs/look_and_feel.lua and configs/input.lua:
    Both look_and_feel.lua and input.lua currently set force_default_wallpaper = -1 and disable_hyprland_logo = false, which forces Hyprland's built-in anime/mascot wallpaper whenever no external wallpaper layer is active. Set force_default_wallpaper = 0 and disable_hyprland_logo = true in both files:
    Bash

    sed -i 's/force_default_wallpaper = -1/force_default_wallpaper = 0/g' ~/.config/hypr/configs/look_and_feel.lua ~/.config/hypr/configs/input.lua
    sed -i 's/disable_hyprland_logo   = false/disable_hyprland_logo   = true/g' ~/.config/hypr/configs/look_and_feel.lua ~/.config/hypr/configs/input.lua
    hyprctl reload

        Verification: Hyprland's default mascot background disappears immediately (revealing either your swww image or a clean black background).

    Start swww-daemon cleanly in the background and load the image:
    If swww-daemon wasn't running (or died because it ran inside a subshell that exited), launch it detached with nohup or setsid and apply the wallpaper:
    Bash

    pkill -x swww-daemon 2>/dev/null || true
    setsid swww-daemon >/dev/null 2>&1 &
    sleep 0.5
    swww img /home/nigle/Pictures/wallpaper/wallpaper.jpg --transition-type none

        Verification: swww query outputs your monitor name (eDP-1 or similar) and currently displaying: image: /home/nigle/Pictures/wallpaper/wallpaper.jpg.

    Update configs/autostart.lua so it persists across reboots:
    Once step 3 displays your wallpaper, write the working command into ~/.config/hypr/configs/autostart.lua (using awww instead of swww if step 1 showed awww is installed):
    Bash

    cat << 'EOF' > ~/.config/hypr/configs/autostart.lua
    hl.on("hyprland.start", function()
        hl.exec_cmd("waybar")
        hl.exec_cmd("dunst")
        hl.exec_cmd("wl-paste --type text --watch cliphist store")
        hl.exec_cmd("swww-daemon")
        hl.exec_cmd("sleep 0.5 && swww img /home/nigle/Pictures/wallpaper/wallpaper.jpg")
    end)
    EOF
    hyprctl reload
    hyprctl configerrors

        Verification: hyprctl configerrors outputs nothing, and logging out and back into Hyprland loads /home/nigle/Pictures/wallpaper/wallpaper.jpg automatically.

Helpful Video Guides

    Fixing swww Wallpaper Not Showing on Hyprland (swww-daemon & force_default_wallpaper)

    Arch Linux Hyprland swww / awww Wallpaper Setup Guide

ok i want to update my github to my current files

Stage all your updated Lua configuration files in ~/.config/hypr, commit them, and push them to the main branch of your GitHub repository.
Push Updated Configs to GitHub

    Review your modified files and stage everything:
    Bash

    cd ~/.config/hypr
    git status
    git add -A

        Verification: git status lists all updated files (configs/autostart.lua, configs/keybinds.lua, configs/look_and_feel.lua, configs/input.lua, etc.) under Changes to be committed.

    Commit the changes with a descriptive message:
    Bash

    git commit -m "Fix keybinds, autostart, wallpaper, and apply ULTRAKILL red theme"

        Verification: Git outputs a summary of changed files and insertions/deletions with working tree clean.

    Push the commit to GitHub:
    Bash

    git push origin main

    (If GitHub rejects the push because the remote repo has an initial commit or README that isn't on your local branch, run git pull --rebase origin main first, then git push origin main.)

        Verification: Refreshing [https://github.com/Butter-restart/hyprland-lua-config](https://github.com/Butter-restart/hyprland-lua-config) in your browser shows the latest commit message and updated .lua files.

Okk I need you to make me a read me file for this repo telling people how to install it....system requirement...pre install requirements etc....but you need to style it to the way i text I will send you an example read me I made

Send it over whenever you're ready! Paste the example README you made right here, and I'll match your exact style, tone, and formatting for your Hyprland Lua config repo (covering system requirements, pre-install packages, installation steps, and keybinds).

# ALRRRIGGGGTTT!!!


so I put a "Tess" banner at the top, kept a ghost logo (`ghost.txt`) cuz like why not, and set up sectioned boxes with red keys, progress bars, and pacman colors at the bottom.


## Peeeewop


Took me like an hour but I like how it looks

<img width="1545" height="926" alt="Fastfetchimg" src="https://github.com/user-attachments/assets/aeaf23de-a925-4c1f-aa94-85b2f03ded5f" />




## LETS GET ER GOINNNNN


Warning: Don’t blindly use my settings unless you know what that entails. Use at your own risk!

drop the files into `~/.config/fastfetch/`:

if you dont have that directory (peasant)

then


```bash

mkdir -p ~/.config/fastfetch

cp config.jsonc ghost.txt DESCRIPTION.txt ~/.config/fastfetch/

```


then run:


```bash

fastfetch

```


## notes / things to keep in mind


-You need a linux based os

    you'll want a nerd font set in your terminal or some of the icons/lines will look like boxes.
    if you swap the logo in `config.jsonc`, keep the path pointing to `~/.config/fastfetch/...` so it finds the file no matter where you run `fastfetch` from.

Markdown

# ALRRRIGGGGTTT!!!

so I set up a modular Hyprland config in pure Lua (`hyprland.lua` + `configs/`), went with an ULTRAKILL blood-red and pitch-black theme because why not, and split everything into clean files so it doesn't turn into a 500-line nightmare.

## Peeeewop

Took a bit of wrestling with Lua syntax and `hyprctl configerrors`, but everything works now—borders, keybinds, brightness/volume keys, clipboard history, and `swww` wallpaper on boot.

*(drop a screenshot of your rice right here once you take one)*

## WHAT YOU NEED FIRST (system & pre-install requirements)

- **OS:** Arch Linux (or any Arch-based distro running Wayland)
- **Hyprland:** Make sure you're on a recent Hyprland build that supports the Lua config API (`0.57+` / Lua stubs in `/usr/share/hypr/stubs/`)
- **Nerd Font:** Install a Nerd Font (like `ttf-jetbrains-mono-nerd`) or your bar and rofi icons will look like sad little boxes

Install all the packages this config actually calls so nothing silently breaks:

```bash
sudo pacman -S --needed hyprland kitty waybar swww dunst rofi-wayland brightnessctl wireplumber grim slurp wl-clipboard cliphist hyprpicker hyprlock nautilus firefox pavucontrol blueman network-manager-applet
```


## WHAT YOU NEED FIRST (system & pre-install requirements)

- **OS:** Arch Linux (or any Arch-based distro running Wayland)
- **Hyprland:** Make sure you're on a recent Hyprland build that supports the Lua config API (`0.57+` / Lua stubs in `/usr/share/hypr/stubs/`)
- **Nerd Font:** Install a Nerd Font (like `ttf-jetbrains-mono-nerd`) or your bar and rofi icons will look like sad little boxes

Install all the packages this config actually calls so nothing silently breaks:

```bash
sudo pacman -S --needed hyprland kitty waybar swww dunst rofi-wayland brightnessctl wireplumber grim slurp wl-clipboard cliphist hyprpicker hyprlock nautilus firefox pavucontrol blueman network-manager-applet
```

## HOW IT'S SPLIT UP

- `hyprland.lua` — Da bigman; sets default apps (`kitty`, `rofi`, `firefox`, `nautilus`) and loads all the modules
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
