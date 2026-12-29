from ctypes import CDLL
CDLL("libgtk-layer-shell.so")
import random
import cairo
import gi
gi.require_version("Gtk", "3.0")
gi.require_version("Gdk", "3.0")
gi.require_version("GtkLayerShell", "0.1")
from gi.repository import Gtk, Gdk, GLib, GtkLayerShell as Shell

SPRITE = [
    "..X......X..",
    "...X....X...",
    "..XXXXXXXX..",
    ".XXXXXXXXXX.",
    "XXOOXXXXOOXX",
    "XXOOXXXXOOXX",
    "XXXXXXXXXXXX",
    "XXXX....XXXX",
    ".XXXXXXXXXX.",
    "..XX....XX..",
]
S = 3

class Pet(Gtk.Window):
    def __init__(self):
        super().__init__()
        Shell.init_for_window(self)
        Shell.set_namespace(self, "glitchpet")
        Shell.set_layer(self, Shell.Layer.TOP)
        Shell.set_anchor(self, Shell.Edge.TOP, True)
        Shell.set_exclusive_zone(self, -1)
        Shell.set_anchor(self, Shell.Edge.LEFT, True)
        self.set_size_request(44, 36)
        self.set_app_paintable(True)
        visual = self.get_screen().get_rgba_visual()
        if visual:
            self.set_visual(visual)
        self.add_events(Gdk.EventMask.BUTTON_PRESS_MASK)
        self.connect("draw", self.draw)
        self.connect("button-press-event", self.click)
        self.width = Gdk.Display.get_default().get_monitor(0).get_geometry().width
        self.height = Gdk.Display.get_default().get_monitor(0).get_geometry().height
        self.x, self.y = self.spot()
        self.tx, self.ty = self.spot()
        self.tick_no = 0
        self.mode, self.left, self.glitch = "walk", 60, 0
        GLib.timeout_add(80, self.tick)

    def spot(self):
        return random.randint(0, self.width - 44), random.randint(45, self.height - 36)

    def tick(self):
        self.tick_no += 1
        self.left -= 1
        self.glitch = max(0, self.glitch - 1)
        if self.left <= 0:
            self.mode = random.choice(["walk", "walk", "idle", "sleep"])
            self.left = random.randint(30, 100)
            self.dir = random.choice([-1, 1])
        if self.mode == "walk":
            dx, dy = self.tx - self.x, self.ty - self.y
            dist = (dx * dx + dy * dy) ** 0.5
            if dist < 5:
                self.tx, self.ty = self.spot()
            else:
                self.x += round(3 * dx / dist)
                self.y += round(3 * dy / dist)
        if random.random() < 0.015:
            self.glitch = 4
        Shell.set_margin(self, Shell.Edge.LEFT, self.x)
        Shell.set_margin(self, Shell.Edge.TOP, self.y)
        self.queue_draw()
        return True

    def click(self, _, event):
        if event.button == 3:
            Gtk.main_quit()
        else:
            self.glitch, self.mode, self.left = 10, "idle", 20
            if random.random() < 0.3:
                self.x, self.y = self.spot()

    def sprite(self, cr, dx, color, jitter, face):
        hop = 3 if self.mode == "walk" and self.tick_no % 4 < 2 else 0
        shut = self.mode == "sleep" or self.tick_no % 45 < 2
        for y, row in enumerate(SPRITE):
            shift = random.randint(-7, 7) if jitter and random.random() < 0.3 else 0
            for x, c in enumerate(row):
                if c == ".":
                    continue
                if c == "O" and face:
                    lit = not shut or y == 5
                    cr.set_source_rgb(*((0.96, 0.96, 0.96) if lit else color))
                else:
                    cr.set_source_rgb(*color)
                cr.rectangle(4 + x * S + dx + shift, 3 + y * S - hop, S, S)
                cr.fill()

    def draw(self, _, cr):
        cr.set_operator(cairo.OPERATOR_SOURCE)
        cr.set_source_rgba(0, 0, 0, 0)
        cr.paint()
        cr.set_operator(cairo.OPERATOR_OVER)
        g = self.glitch > 0
        if g:
            self.sprite(cr, -5, (0, 0.9, 1), True, False)
            self.sprite(cr, 5, (1, 1, 1), True, False)
        self.sprite(cr, 0, (0.86, 0.15, 0.15), g, True)

pet = Pet()
pet.show_all()
Gtk.main()
