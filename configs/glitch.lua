local shader = os.getenv("HOME") .. "/.config/hypr/shaders/glitch.frag"
local on, busy = true, false

local function set(path) hl.config({ decoration = { screen_shader = path } }) end

local function glitch()
    if not on or busy then return end
    busy = true
    set(shader)
    hl.timer(function() set("") end, { timeout = 130, type = "oneshot" })
    hl.timer(function() busy = false end, { timeout = 400, type = "oneshot" })
end

for _, event in ipairs({
    "workspace.active", "workspace.special_active",
    "window.open", "window.close",
    "window.move_to_workspace", "window.fullscreen",
    "layer.opened", "layer.closed",
}) do
    hl.on(event, function() glitch() end)
end

hl.bind(mainMod .. " + G", function()
    on = not on
    set("")
end)

hl.curve("snap",   { type = "bezier", points = { { 0.1, 1.5 },  { 0.2, 1 } } })
hl.curve("jolt",   { type = "bezier", points = { { 0.8, -0.6 }, { 0.2, 1.6 } } })
hl.curve("steady", { type = "bezier", points = { { 0, 0 },      { 1, 1 } } })

local function anim(leaf, speed, curve, style)
    hl.animation({ leaf = leaf, enabled = true, speed = speed, bezier = curve, style = style })
end

anim("windowsIn",        3.5, "jolt", "popin 55%")
anim("windowsOut",       3,   "jolt", "popin 60%")
anim("windowsMove",      3.5, "jolt")
anim("layersIn",         3,   "jolt", "popin 70%")
anim("layersOut",        2.5, "jolt", "popin 80%")
anim("fade",             2,   "jolt")
anim("border",           2,   "jolt")
anim("workspaces",       3.5, "jolt", "slidefade 25%")
anim("workspacesIn",     3.5, "jolt", "slidefade 25%")
anim("workspacesOut",    3,   "jolt", "slidefade 25%")
anim("specialWorkspace", 4,   "jolt", "slidevert")
anim("borderangle",      25,  "steady", "loop")
