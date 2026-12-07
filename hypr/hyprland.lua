------------------
---- MONITORS ----
------------------

hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = "1",
})

-------------------
---- AUTOSTART ----
-------------------

hl.on("hyprland.start", function () 
   hl.exec_cmd("foot")
   hl.exec_cmd("swaybg -i /$HOME/.config/wallpaper/wallpaper.png -m fill")
end)

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-----------------------
----- PERMISSIONS -----
-----------------------

-- hl.config({
--   ecosystem = {
--     enforce_permissions = true,
--   },
-- })

-- hl.permission("/usr/(bin|local/bin)/grim", "screencopy", "allow")
-- hl.permission("/usr/(lib|libexec|lib64)/xdg-desktop-portal-hyprland", "screencopy", "allow")
-- hl.permission("/usr/(bin|local/bin)/hyprpm", "plugin", "allow")

-----------------------
---- LOOK AND FEEL ----
-----------------------

local active_border_color   = { colors = {"rgba(33ccffee)", "rgba(00ff99ee)"}, angle = 45 }
local inactive_border_color = "rgba(595959aa)"

hl.config({
    general = {
        gaps_in  = 5,
        gaps_out = 10,
        border_size = 2,

        col = {
            active_border = active_border_color, 
            inactive_border = inactive_border_color,
        },

        resize_on_border = true,
	      extend_border_grab_area = 8,
	      hover_icon_on_border = true,
        allow_tearing = false,
        layout = "dwindle",
    },

    decoration = {
        rounding       = 0,

        shadow = {
            enabled      = false,
        },

        blur = {
            enabled   = true,
        },
    },

    animations = {
        enabled = false,
    },
})

hl.config({
    dwindle = {
        preserve_split = true,
	      force_split = 2,
    },
    master = {
        new_status = "master",
    },
    scrolling = {
	    column_width = 0.49,
    },
    misc = {
        disable_hyprland_logo   = true,
	      disable_splash_rendering = true,
	      background_color = "rgb(000000)",
	      focus_on_activate = true,
	      anr_missed_pings = 3,
	      on_focus_under_fullscreen = 1,
	      initial_workspace_tracking = 0,
    },
    cursor = {
	    hide_on_key_press = true,
	    warp_on_change_workspace = 1,
    },
    render = {
	    cm_auto_hdr = 0,
    },
    binds = {
	    hide_special_on_workspace_change = true,
    },
    
})

---------------
---- INPUT ----
---------------

hl.config({
    input = {
        kb_layout  = "us",
        kb_variant = "",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",

        follow_mouse = 1,

        sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.

        touchpad = {
            natural_scroll = false,
        },
    },
})

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace"
})

hl.device({
    name        = "epic-mouse-v1",
    sensitivity = -0.5,
})


---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER" 

-- terminal
hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd("foot"))

-- kill current window
local closeWindowBind = hl.bind(mainMod .. " + Q", hl.dsp.window.close())

-- logout
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))

-- file manager
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("foot -e yazi"))

-- app launcher
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd("fuzzel"))

-- bluetooth-manager
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("foot -e bluetui"))

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i}))
    hl.bind(mainMod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
end

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })

-- Screenshot
hl.bind("PRINT", hl.dsp.exec_cmd([[mkdir -p ~/Pictures/screenshots && grim -g "$(slurp)" - | tee "$HOME/Pictures/screenshots/$(date +%Y-%m-%d_%H-%M-%S).png" | wl-copy]]))

-- alt tabbing
hl.bind(mainMod .. " + TAB", hl.dsp.focus({ workspace = "previous" }))

-- browser
hl.bind(mainMod .. " + SHIFT + RETURN", hl.dsp.exec_cmd("chromium"))

-- volume control
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd("foot -e wiremix"))

-- music player 
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("foot -e cmus"))

--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

local suppressMaximizeRule = hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

hl.window_rule({
    -- Fix some dragging issues with XWayland
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})
