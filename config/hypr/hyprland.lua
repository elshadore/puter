-- My Hyprland Config :)

hl.on("hyprland.start", function()
    hl.exec_cmd("systemctl --user restart quickshell.service")
    hl.exec_cmd("nm-applet")
    hl.exec_cmd("emacs", { workspace = "1 silent" })
    hl.exec_cmd("firefox", { workspace = "2 silent" })
    hl.exec_cmd("kitty -e btop", { workspace = "10 silent" })
end)

hl.monitor({
    output = "HDMI-A-1",
    mode = "preferred",
    position = "auto",
    scale = 1,
})

hl.monitor({
    output = "HDMI-A-2",
    mode = "preferred",
    position = "auto",
    scale = 1,
})

hl.workspace_rule({ workspace = "1",  monitor = "HDMI-A-1", default = true })
hl.workspace_rule({ workspace = "10", monitor = "HDMI-A-2", default = true })

hl.env("XCURSOR_SIZE", "32")
hl.env("HYPRCURSOR_SIZE", "32")

hl.config({
    general = {
        gaps_in = 3,
        gaps_out = 10,
        border_size = 2,
        col = {
            active_border   = { colors = {"rgba(9990caff)", "rgba(a871c1ff)"}, angle = 45 },
            inactive_border = "rgba(050311ff)",
        },
        resize_on_border = false,
        allow_tearing = false,
        layout = "dwindle",
    },

    decoration = {
        rounding = 1,
        rounding_power = 4,
        active_opacity = 1.0,
        inactive_opacity = 1.0,
        shadow = {
            enabled = true,
            range = 2,
            render_power = 3,
            color = "rgba(000000ff)"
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
})

hl.curve("easeOutQuint", { type = "bezier", points = {{0.23, 1}, {0.32, 1}} })
hl.curve("easeInOutCubic", { type = "bezier", points = {{0.65, 0.05}, {0.36, 1}} })
hl.curve("linear", { type = "bezier", points = {{0, 0}, {1, 1}} })
hl.curve("almostLinear", { type = "bezier", points = {{0.5, 0.5}, {0.75, 1}} })
hl.curve("quick", { type = "bezier", points = {{0.15, 0}, {0.1, 1}} })

hl.curve("easy", { type = "spring", mass = 1, stiffness = 238.1191, damping = 24.21279333 })

hl.animation({ leaf = "global",        enabled = true,  speed = 10, bezier = "default" })
-- hl.animation({ leaf = "borderangle",   enabled = true,  speed = 50, bezier = "linear", style = "loop" })
hl.animation({ leaf = "borderangle",   enabled = false })
hl.animation({ leaf = "border",        enabled = true,  speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows",       enabled = true,  speed = 4.79, spring = "easy" })
hl.animation({ leaf = "windowsIn",     enabled = true,  speed = 4.1,  spring = "easy",         style = "popin 87%" })
hl.animation({ leaf = "windowsOut",    enabled = true,  speed = 1.49, bezier = "linear",       style = "popin 87%" })
hl.animation({ leaf = "fadeIn",        enabled = true,  speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",       enabled = true,  speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade",          enabled = true,  speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers",        enabled = true,  speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",      enabled = true,  speed = 4,    bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true,  speed = 1.5,  bezier = "linear",       style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true,  speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true,  speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces",    enabled = true,  speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesIn",  enabled = true,  speed = 1.21, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesOut", enabled = true,  speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "zoomFactor",    enabled = true,  speed = 7,    bezier = "quick" })

hl.config({
    dwindle = {
        preserve_split = true,
    },
})

hl.config({
    master = {
        new_status = "master",
    },
})

hl.config({
    scrolling = {
        fullscreen_on_one_column = true,
    },
})

hl.config({
    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
    },
})

hl.config({
    layers = {
        allow_new_top_layers_over_existing_fullscreen = true,
    },
})

hl.config({
    input = {
        kb_layout = "gb",
        kb_variant = "",
        kb_model = "",
        kb_options = "",
        kb_rules = "",
        follow_mouse = 1,
        sensitivity = 0,
        repeat_delay = 200,
        repeat_rate = 80,
        touchpad = {
            natural_scroll = false,
        },
        tablet = {
            output = "HDMI-A-1",
        },
    },
})

hl.config({
    cursor = {
        hide_on_key_press = true,
    },
})

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace"
})

hl.device({
    name = "epic-mouse-v1",
    sensitivity = -0.5,
})

local mod = "SUPER"

local function set_layout(name)
    hl.workspace_rule({ workspace = tostring(hl.get_active_workspace().id), layout = name })
end

hl.bind(mod .. " + shift + q", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))

hl.bind(mod .. " + return", hl.dsp.exec_cmd("kitty"))
hl.bind(mod .. " + w", hl.dsp.window.close())
hl.bind(mod .. " + space", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mod .. " + f", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))
hl.bind(mod .. " + e", hl.dsp.exec_cmd("emacs"))
hl.bind(mod .. " + semicolon", hl.dsp.exec_cmd("rofi -show drun -show-icons"))
hl.bind(mod .. " + m", hl.dsp.exec_cmd("rofi -show window -show-icons"))
hl.bind(mod .. " + Insert", hl.dsp.exec_cmd("cliphist list | rofi -dmenu -display-columns 2 -p clipboard | cliphist decode | wl-copy"))
hl.bind(mod .. " + slash", hl.dsp.exec_cmd("dunstctl close"))
hl.bind(mod .. " + shift + slash", hl.dsp.exec_cmd("dunstctl close-all"))

local function generate_direction_binds(map)
	local function generate_direction_bind(key, direction)
        hl.bind(mod .. " + " .. key, hl.dsp.focus({ direction = direction }))
        hl.bind(mod .. " + shift + " .. key, hl.dsp.window.move({ direction = direction }))
        hl.bind(mod .. " + control + " .. key, hl.dsp.window.swap({ direction = direction }))
    end
    generate_direction_bind(map.left, "left")
    generate_direction_bind(map.down, "down")
    generate_direction_bind(map.up, "up")
    generate_direction_bind(map.right, "right")
end

generate_direction_binds({
    left = "left",
    down = "down",
    up = "up",
    right = "right",
})
generate_direction_binds({
    left = "h",
    down = "j",
    up = "k",
    right = "l",
})

hl.bind(mod .. " + period", hl.dsp.focus({ monitor = "right" }))
hl.bind(mod .. " + comma", hl.dsp.focus({ monitor = "left" }))
hl.bind(mod .. " + shift + period", hl.dsp.window.move({ monitor = "right" }))
hl.bind(mod .. " + shift + comma", hl.dsp.window.move({ monitor = "left" }))

hl.bind(mod .. " + n", hl.dsp.layout("cyclenext"))
hl.bind(mod .. " + p", hl.dsp.layout("cycleprev"))

hl.bind(mod .. " + t", function() set_layout("dwindle") end)
hl.bind(mod .. " + s", function() set_layout("monocle") end)

hl.bind(mod .. " + grave", hl.dsp.focus({ workspace = 1 }))
hl.bind(mod .. " + 1", hl.dsp.focus({ workspace = 2 }))
hl.bind(mod .. " + 2", hl.dsp.focus({ workspace = 3 }))
hl.bind(mod .. " + 3", hl.dsp.focus({ workspace = 4 }))
hl.bind(mod .. " + 4", hl.dsp.focus({ workspace = 5 }))
hl.bind(mod .. " + 5", hl.dsp.focus({ workspace = 6 }))
hl.bind(mod .. " + 6", hl.dsp.focus({ workspace = 7 }))
hl.bind(mod .. " + 7", hl.dsp.focus({ workspace = 8 }))
hl.bind(mod .. " + 8", hl.dsp.focus({ workspace = 9 }))
hl.bind(mod .. " + 9", hl.dsp.focus({ workspace = 10 }))

hl.bind(mod .. " + shift + grave", hl.dsp.window.move({ workspace = 1, follow = false }))
hl.bind(mod .. " + shift + 1", hl.dsp.window.move({ workspace = 2, follow = false }))
hl.bind(mod .. " + shift + 2", hl.dsp.window.move({ workspace = 3, follow = false }))
hl.bind(mod .. " + shift + 3", hl.dsp.window.move({ workspace = 4, follow = false }))
hl.bind(mod .. " + shift + 4", hl.dsp.window.move({ workspace = 5, follow = false }))
hl.bind(mod .. " + shift + 5", hl.dsp.window.move({ workspace = 6, follow = false }))
hl.bind(mod .. " + shift + 6", hl.dsp.window.move({ workspace = 7, follow = false }))
hl.bind(mod .. " + shift + 7", hl.dsp.window.move({ workspace = 8, follow = false }))
hl.bind(mod .. " + shift + 8", hl.dsp.window.move({ workspace = 9, follow = false }))
hl.bind(mod .. " + shift + 9", hl.dsp.window.move({ workspace = 10, follow = false }))

hl.bind(mod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })

hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

hl.window_rule({
    name  = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})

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

hl.window_rule({
    name  = "runelite-tooltips-no-focus",
    match = {
        class = "^(net-runelite-client-RuneLite)$",
        title = "^win(.*)$",
    },
    no_initial_focus = true,
})

hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },
    move  = "20 monitor_h-120",
    float = true,
})

hl.layer_rule({
    name  = "rofi-no-anim",
    match = { namespace = "rofi" },
    no_anim = true,
})
