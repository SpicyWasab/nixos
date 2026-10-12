-- MONITORS --
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })

-- some variables --
local terminal = "kitty"

-- CONFIG VARIABLES --
hl.config({
    general = {
        gaps_in = 5,
        gaps_out = 10,
        border_size = 2,
        resize_on_border = true
    },

    decoration = {
        rounding = 10,

        shadow = {
            enabled = true,
            range = 4,
            render_power = 3
        },

        blur = {
            enabled = true,
            size = 3,
            passes =  1,
            vibrancy = 0.1696
        },
    },

    input = {
        kb_layout = "fr",
        kb_variant = "oss",
        follow_mouse = 1,
        
        touchpad = {
            natural_scroll = true
        }
    },
})

-- BINDS --
hl.bind("SUPER + T", hl.dsp.exec_cmd(terminal))
hl.bind("SUPER + Q", hl.dsp.window.close())
hl.bind("SUPER + V", hl.dsp.window.float())

hl.bind("SUPER + left", hl.dsp.focus({ direction = "l" }))
hl.bind("SUPER + right", hl.dsp.focus({ direction = "r" }))
hl.bind("SUPER + up", hl.dsp.focus({ direction = "u" }))
hl.bind("SUPER + down", hl.dsp.focus({ direction = "d" }))

hl.bind("SUPER + ampersand", hl.dsp.focus({ workspace = 1 }))
hl.bind("SUPER + eacute", hl.dsp.focus({ workspace = 2 }))
hl.bind("SUPER + quotedbl", hl.dsp.focus({ workspace = 3 }))
hl.bind("SUPER + apostrophe", hl.dsp.focus({ workspace = 4 }))
hl.bind("SUPER + parenleft", hl.dsp.focus({ workspace = 5 }))

hl.bind("SUPER + SHIFT + ampersand", hl.dsp.window.move({ workspace = 1 }))
hl.bind("SUPER + SHIFT + eacute", hl.dsp.window.move({ workspace = 2 }))
hl.bind("SUPER + SHIFT + quotedbl", hl.dsp.window.move({ workspace = 3 }))
hl.bind("SUPER + SHIFT + apostrophe", hl.dsp.window.move({ workspace = 4 }))
hl.bind("SUPER + SHIFT + parenleft", hl.dsp.window.move({ workspace = 5 }))

hl.bind("SUPER + S", hl.dsp.workspace.toggle_special("special"))
hl.bind("SUPER + SHIFT + S", hl.dsp.window.move({ workspace = "special" }))

hl.bind("SUPER + mouse:272", hl.dsp.window.drag(), { mouse = true })    -- ALT + LMB = Move a window
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })

hl.bind("SUPER + SPACE", hl.dsp.global("caelestia:launcher"))
hl.bind("SUPER + D", hl.dsp.global("caelestia:dashboard"))
hl.bind("SUPER + L", hl.dsp.global("caelestia:session"))
hl.bind("PRINT", hl.dsp.global("caelestia:screenshotFreezeClip"))

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true, repeating = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.global("caelestia:brightnessUp"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.global("caelestia:brightnessDown"), { locked = true, repeating = true })

hl.bind("XF86AudioNext", hl.dsp.global("caelestia:mediaNext"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.global("caelestia:mediaPrev"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.global("caelestia:mediaToggle"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.global("caelestia:mediaToggle"), { locked = true })

-- GESTURES --
hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace"
})
hl.gesture({
    fingers = 3,
    direction = "up",
    action = function() hl.dispatch(hl.dsp.global("caelestia:launcher")) end
})
hl.gesture({
    fingers = 3,
    direction = "down",
    action = function() hl.dispatch(hl.dsp.global("caelestia:dashboard")) end
})