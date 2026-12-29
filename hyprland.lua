-- Main Hyprland 0.57 Lua configuration entry point
-- Modular layout under ~/.config/hypr/configs/

local config_dir = (os.getenv("XDG_CONFIG_HOME") or (os.getenv("HOME") .. "/.config")) .. "/hypr"
package.path = package.path .. ";" .. config_dir .. "/?.lua;" .. config_dir .. "/?/init.lua"

-- Core modifier and default application definitions
mainMod         = "SUPER"
terminal        = "kitty"
fileManager     = "nautilus"
browser         = "firefox"
menu            = "rofi -show drun -show-icons"
runMenu         = "rofi -show run"
windowSwitcher  = "rofi -show window"
screenshotCmd   = "grim -g \"$(slurp)\" - | wl-copy"
fullScreenShot  = "grim - | wl-copy"
colorPickerCmd  = "hyprpicker -a"
lockCmd         = "hyprlock"
audioMixer      = "pavucontrol"
bluetoothGui    = "blueman-manager"
networkGui      = "nm-connection-editor"
themeManager    = "nwg-look"
displayManager  = "nwg-displays"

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

load_module("configs.glitch", false)

hl.on("hyprland.start", function()
    hl.exec_cmd("python3 $HOME/.config/hypr/scripts/glitchpet.py")
end)
