hl.config({
    general = {
        gaps_in = 6,
        gaps_out = 16,
        border_size = 2,
        col = { active_border = "rgb(ea6f86)", inactive_border = "rgb(2d2032)" },
        layout = "dwindle",
    },
    decoration = {
        rounding = 8,
        shadow = { enabled = false },
        blur = { enabled = false },
    },
    dwindle = { preserve_split = true },
    -- swaybg draws the wallpaper.
    misc = { disable_hyprland_logo = true, force_default_wallpaper = 0 },
})

hl.curve("soft", { type = "bezier", points = { {0.23, 1}, {0.32, 1} } })
hl.animation({ leaf = "global", enabled = true, speed = 3, bezier = "soft" })

local mod = "SUPER"
hl.bind(mod .. " + Return", hl.dsp.exec_cmd("kitty"))
hl.bind(mod .. " + D", hl.dsp.exec_cmd("fuzzel"))
hl.bind(mod .. " + Q", hl.dsp.window.close())
for _, way in ipairs({ "left", "right", "up", "down" }) do
    hl.bind(mod .. " + " .. way, hl.dsp.focus({ direction = way }))
    hl.bind(mod .. " + SHIFT + " .. way, hl.dsp.window.move({ direction = way }))
end
for i = 1, 5 do
    hl.bind(mod .. " + " .. i, hl.dsp.focus({ workspace = i }))
    hl.bind(mod .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = i }))
end
hl.bind(mod .. " + F", hl.dsp.window.fullscreen())
hl.bind(mod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mod .. " + SHIFT + E", hl.dsp.exit())
hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

local held = { locked = true, repeating = true }
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), held)
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), held)
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl set 5%+"), held)
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 5%-"), held)

-- Last, so that it wins over everything above.
dofile("@DONBURI_LOCAL@/machine.lua")
