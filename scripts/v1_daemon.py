#!/usr/bin/env python3
import os
import socket
import subprocess
import threading, time
import threading
import time


SIG = os.environ.get("HYPRLAND_INSTANCE_SIGNATURE")
XDG = os.environ.get("XDG_RUNTIME_DIR")
SOCKET_PATH = f"{XDG}/hypr/{SIG}/.socket2.sock"

WALLPAPERS = {
    "1": "/home/nigle/Pictures/wallpaper/wallpaper.jpg",
    "2": "/home/nigle/Pictures/wallpaper/wallpaper.jpg",
    "3": "/home/nigle/Pictures/wallpaper/wallpaper.jpg",
}

BORDER_COLORS = {
    "kitty": "rgba(dc2626ff)",
    "firefox": "rgba(52525bff)",
    "chromium": "rgba(52525bff)",
    "burp": "rgba(f59e0b)",
}

def glitch_pulse(duration=0.12):
    def _run():
        hypr_eval("decoration:screen_shader /home/nigle/.config/hypr/scripts/v1_hud.glsl")
        time.sleep(duration)
        hypr_eval("decoration:screen_shader [[EMPTY]]")
    threading.Thread(target=_run, daemon=True).start()

def hypr_eval(cmd):
    subprocess.run(["hyprctl", "keyword"] + cmd.split(), stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    def glitch_pulse(duration=0.10):
    def _run():
        hypr_eval("decoration:screen_shader /home/nigle/.config/hypr/scripts/v1_hud.glsl")
        time.sleep(duration)
        hypr_eval("decoration:screen_shader [[EMPTY]]")
    threading.Thread(target=_run, daemon=True).start()



def handle_event(line):
    if ">>" not in line:
        return
    event, data = line.strip().split(">>", 1)

    if event == "activewindow":
        app_class = data.split(",")[0].lower()
        color = BORDER_COLORS.get(app_class, "rgba(dc2626ff)")
        hypr_eval(f"general:col.active_border {color}")

    elif event == "workspace":
        glitch_pulse(0.10)
        ws = data.strip()
        wall = WALLPAPERS.get(ws)
        if wall and os.path.exists(wall):
            subprocess.Popen([
                "awww", "img", wall,
                "--transition-type", "wipe",
                "--transition-duration", "0.35",
                "--transition-fps", "144"
            ], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)

    elif event == "fullscreen":
        if data == "1":
            hypr_eval("decoration:blur:enabled false")
            subprocess.run(["dunstctl", "set-paused", "true"], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        else:
            hypr_eval("decoration:blur:enabled true")
            subprocess.run(["dunstctl", "set-paused", "false"], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)

def main():
    if not os.path.exists(SOCKET_PATH):
        print(f"Socket not found: {SOCKET_PATH}")
        return

    with socket.socket(socket.AF_UNIX, socket.SOCK_STREAM) as client:
        client.connect(SOCKET_PATH)
        buffer = ""
        while True:
            chunk = client.recv(4096).decode("utf-8", errors="ignore")
            if not chunk:
                break
            buffer += chunk
            while "\n" in buffer:
                line, buffer = buffer.split("\n", 1)
                handle_event(line)

if __name__ == "__main__":
    main()
