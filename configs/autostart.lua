hl.on("hyprland.start", function()

    hl.exec_cmd("hypridle")
    hl.exec_cmd("python3 /home/nigle/.config/hypr/scripts/v1_daemon.py")
    hl.exec_cmd("waybar")
    hl.exec_cmd("dunst")
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("sh -c 'awww-daemon & until awww query >/dev/null 2>&1; do sleep 0.2; done; awww img /home/nigle/Pictures/wallpaper/wallpaper.jpg'")
end)
