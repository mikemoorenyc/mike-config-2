hl.config({
    general = {
        gaps_in  = 2,
        gaps_out = 4,

        border_size = 1,

        col = {
            active_border   = "#424247",
            inactive_border = "rgb(1c1c1e)",
        },

        -- Set to true to enable resizing windows by clicking and dragging on borders and gaps
        resize_on_border = false,

        -- Please see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Tearing/ before you turn this on
        allow_tearing = false,

        layout = "dwindle",
    },

    decoration = {
        rounding= 2,
        

        -- Change transparency of focused and unfocused windows
        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled      = false
        },

        blur = {
            enabled   = false
        },
    },

    animations = {
        enabled = false,
    },
})

-- Default curves and animations, see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Animations/
hl.curve("easeOutQuint",   { type = "bezier", points = { {0.23, 1},    {0.32, 1}    } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1}    } })
hl.curve("linear",         { type = "bezier", points = { {0, 0},       {1, 1}       } })
hl.curve("almostLinear",   { type = "bezier", points = { {0.5, 0.5},   {0.75, 1}    } })
hl.curve("quick",          { type = "bezier", points = { {0.15, 0},    {0.1, 1}     } })

-- Default springs
hl.curve("easy",           { type = "spring", mass = 1, stiffness = 71.2633, dampening = 15.8273644 })

hl.animation({ leaf = "global",        enabled = true,  speed = 10,   bezier = "default" })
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


--WINDOW RULES
---TUIS
hl.window_rule({
  name = "TUI POSITIONING",
  match = {
    class = "org.mike.tui.*"
  },
  float=true,
  center=true ,
  maximize=false
 
})

hl.config({
    plugin = {
        hyprbars = {
            bar_height = 32,
            enabled=true,
            bar_part_of_window=true,
            bar_precedence_over_border=true,
            bar_color="#424247",
            bar_text_font="Noto Sans",
            bar_text_size=16,
            ["col.text"]="rgb(f2f2f7)",
            bar_padding=16,
            bar_button_padding=12,
            icon_on_hover=true,
            inactive_button_color="rgb(2c2c2e)"
        }
    }
})
--- buttons 
hl.plugin.hyprbars.add_button({
    bg_color = "rgb(ff383c)",
    fg_color = "rgb(f2f2f7)",
    size=18,
    icon="",
    action = "hyprctl dispatch 'hl.dsp.window.close()'"
})
hl.plugin.hyprbars.add_button({
    bg_color = "rgb(008932)",
    fg_color = "rgb(f2f2f7)",
    size=18,
    icon="",
    action = "qs -c /home/admin/.config/my-quickshell ipc call keybinds toggleMaximized"
})
hl.plugin.hyprbars.add_button({
    bg_color = "#ffcc00",
    fg_color = "rgb(f2f2f7)",
    size=18,
    icon="",
    action = "qs -c /home/admin/.config/my-quickshell ipc call keybinds toggleMinimized true"
})
--"rgb(ffcc00)" 
--STYLING FOR HEADER BAR
hl.window_rule({
    name="BAR INACTIVE",
    match = {
        focus = false 
    },
    ['hyprbars:bar_color'] = "rgb(1c1c1e)",
    ["hyprbars:title_color"] = "rgb(636366)"
})



--
--windowrule {
 -- name=hidden_window
 -- float=true
 ---- size=0 0
 -- no_initial_focus=true
  --move=0 0\
 --- border_size=0
 -- hyprbars:no_bar=true
----  match:title=HIDDEN
--}
--