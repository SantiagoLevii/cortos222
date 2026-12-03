-- Shortcuts de Levi para Hyprland (version Lua, para hyprland-lua fork).
-- Standalone: no depende de variables externas (SCRIPTS, ROFI_LAUNCHER, etc).
-- Carga desde tu hyprland.lua con:
--     dofile(os.getenv("HOME") .. "/.config/hypr/cortos.lua")


-- --- Lanzadores ---
hl.bind("SUPER + SHIFT + L", hl.dsp.exec_cmd("hyprlock"))
hl.bind("SUPER + Return",    hl.dsp.exec_cmd("kitty"))
hl.bind("SUPER + bar",       hl.dsp.exec_cmd("rofi -show drun"))
hl.bind("SUPER + Escape",    hl.dsp.exec_cmd("quickshell ipc call powermenu toggle"))
hl.bind("SUPER + F1",        hl.dsp.exec_cmd("quickshell ipc call cheatsheet toggle"))

-- --- Sesion ---
hl.bind("SUPER + ALT + Q",   hl.dsp.exit())
hl.bind("SUPER + ALT + R",   hl.dsp.exec_cmd("hyprctl reload"))

-- --- Ventanas ---
hl.bind("SUPER + W",         hl.dsp.window.close())
hl.bind("SUPER + SHIFT + W", hl.dsp.window.kill())
hl.bind("SUPER + M", hl.dsp.exec_cmd(
    "hyprctl keyword general:layout $(hyprctl getoption general:layout | grep -q monocle && echo dwindle || echo monocle)"
))
hl.bind("SUPER + ALT + M",   hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }))
hl.bind("SUPER + T",         hl.dsp.window.float({ action = "unset" }))
hl.bind("SUPER + SHIFT + T", hl.dsp.window.pseudo({ action = "toggle" }))
hl.bind("SUPER + S",         hl.dsp.window.float({ action = "toggle" }))
hl.bind("SUPER + F",         hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))
hl.bind("SUPER + CTRL + Y",  hl.dsp.exec_cmd("hyprctl dispatch pin"))
hl.bind("SUPER + G",         hl.dsp.layout("movetoroot"))

-- --- Focus / swap direccional ---
for key, dir in pairs({ Left = "left", Down = "down", Up = "up", Right = "right" }) do
    hl.bind("SUPER + "         .. key, hl.dsp.focus({ direction = dir }))
    hl.bind("SUPER + SHIFT + " .. key, hl.dsp.window.swap({ direction = dir }))
end

-- --- Ciclo ventanas / workspaces ---
hl.bind("SUPER + C",            hl.dsp.window.cycle_next())
hl.bind("SUPER + SHIFT + C",    hl.dsp.window.cycle_next({ next = false }))
hl.bind("SUPER + bracketleft",  hl.dsp.focus({ workspace = "m-1" }))
hl.bind("SUPER + bracketright", hl.dsp.focus({ workspace = "m+1" }))
hl.bind("SUPER + Tab",          hl.dsp.focus({ last = true }))
hl.bind("SUPER + O",            hl.dsp.exec_cmd("hyprctl dispatch cyclenext prev hist"))
hl.bind("SUPER + I",            hl.dsp.exec_cmd("hyprctl dispatch cyclenext hist"))

-- --- Workspaces 1-10 (sin pinning de monitor: portable a cualquier setup) ---
local workspace_keys = { ["1"]=1, ["2"]=2, ["3"]=3, ["4"]=4, ["5"]=5,
                         ["6"]=6, ["7"]=7, ["8"]=8, ["9"]=9, ["0"]=10 }
for key, ws in pairs(workspace_keys) do
    hl.bind("SUPER + " .. key,         hl.dsp.focus({ workspace = ws }))
    hl.bind("SUPER + SHIFT + " .. key, hl.dsp.window.move({ workspace = ws, follow = false }))
end

-- --- Preselect (dwindle) ---
for key, dir in pairs({ Left = "l", Down = "d", Up = "u", Right = "r" }) do
    hl.bind("SUPER + CTRL + ALT + " .. key, hl.dsp.layout("preselect " .. dir))
end

-- --- Mover / resize flotantes (teclado, 20px) ---
hl.bind("SUPER + CTRL + Left",  hl.dsp.window.move({ x = -20, y =   0, relative = true }))
hl.bind("SUPER + CTRL + Down",  hl.dsp.window.move({ x =   0, y =  20, relative = true }))
hl.bind("SUPER + CTRL + Up",    hl.dsp.window.move({ x =   0, y = -20, relative = true }))
hl.bind("SUPER + CTRL + Right", hl.dsp.window.move({ x =  20, y =   0, relative = true }))

hl.bind("SUPER + ALT + Left",  hl.dsp.window.resize({ x = -20, y =   0, relative = true }))
hl.bind("SUPER + ALT + Down",  hl.dsp.window.resize({ x =   0, y =  20, relative = true }))
hl.bind("SUPER + ALT + Up",    hl.dsp.window.resize({ x =   0, y = -20, relative = true }))
hl.bind("SUPER + ALT + Right", hl.dsp.window.resize({ x =  20, y =   0, relative = true }))

-- --- Mouse (drag / resize) ---
hl.bind("SUPER + mouse:272",        hl.dsp.window.drag(),   { mouse = true })
hl.bind("CTRL + SUPER + mouse:272", hl.dsp.window.resize(), { mouse = true })

-- --- Apps ---
hl.bind("SUPER + SHIFT + F", hl.dsp.exec_cmd("chromium"))
hl.bind("SUPER + SHIFT + D", hl.dsp.exec_cmd("discord"))
hl.bind("SUPER + SHIFT + S", hl.dsp.exec_cmd("steam"))
hl.bind("SUPER + SHIFT + M", hl.dsp.exec_cmd("minecraft-launcher"))

-- --- Sistema ---
hl.bind("CTRL + SUPER + ALT + P", hl.dsp.exec_cmd("systemctl poweroff"))
local SCREENSHOT = [[grim -g "$(slurp; sleep 0.2)" - | wl-copy]]
hl.bind("CTRL + SUPER + ALT + C", hl.dsp.exec_cmd(SCREENSHOT))
hl.bind("SUPER + Print",          hl.dsp.exec_cmd(SCREENSHOT))

-- --- Volumen (wpctl, sin scripts custom) ---
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute   @DEFAULT_AUDIO_SINK@ toggle"), { locked = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),    { locked = true, repeating = true })
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"),    { locked = true, repeating = true })
