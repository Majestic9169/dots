-- Hyprland Lua config (migrated from hyprland.conf)
-- https://wiki.hypr.land/configuring/

------------------
---- MONITORS ----
------------------

hl.monitor({
	output = "",
	mode = "highres",
	position = "auto",
	scale = 1.20,
})

hl.config({
	xwayland = {
		force_zero_scaling = true,
	},
})

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

hl.env("GDK_SCALE", "1.00")
hl.env("XCURSOR_SIZE", "24")
hl.env("QT_QPA_PLATFORMTHEME", "qt5ct") -- change to qt6ct if you have that
hl.env("SLURP_ARGS", "-d -b -B F050F022 -b 10101022 -c ff00ff")

-------------------
---- AUTOSTART ----
-------------------

hl.on("hyprland.start", function()
	hl.exec_cmd("swww-daemon && ~/.config/my-scripts/swww-randomwall.sh")
	hl.exec_cmd("clipse -listen")
	hl.exec_cmd("dunst")
	hl.exec_cmd("dbus-update-activation-environment --all")
	hl.exec_cmd("waybar")
	hl.exec_cmd("sleep 3 && asusctl profile set Quiet")
	hl.exec_cmd("wlsunset -t 3000 -S $(date +%H:%M)")
	-- Audio stack
	hl.exec_cmd("pipewire")
	hl.exec_cmd("wireplumber")
	hl.exec_cmd("pipewire-pulse")
	-- hl.exec_cmd("[ ! -s ~/.config/mpd/mpd.pid ] && mpd ~/.config/mpd/mpd.conf")
end)

-----------------------
---- LOOK AND FEEL ----
-----------------------

hl.config({
	debug = {
		disable_logs = false,
		gl_debugging = true,
	},

	general = {
		gaps_in = 0,
		gaps_out = 0,
		border_size = 0,

		col = {
			active_border = { colors = { "rgba(33ccff69)", "rgba(00ff9969)" }, angle = 45 },
			inactive_border = "rgba(595959aa)",
		},

		-- Please see https://wiki.hypr.land/Configuring/Tearing/ before you turn this on
		allow_tearing = false,

		layout = "dwindle",
	},

	decoration = {
		rounding = 1,
	},

	animations = {
		enabled = false,
	},
})

-- Curves and animations (kept so you can flip animations.enabled back on)
hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })
hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })
hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })
hl.curve("almostLinear", { type = "bezier", points = { { 0.5, 0.5 }, { 0.75, 1 } } })
hl.curve("quick", { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })

hl.animation({ leaf = "global", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "border", enabled = true, speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows", enabled = true, speed = 4.79, bezier = "easeOutQuint" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 4.1, bezier = "easeOutQuint", style = "popin 87%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.49, bezier = "linear", style = "popin 87%" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade", enabled = true, speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers", enabled = true, speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 4, bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 1.5, bezier = "linear", style = "fade" })
hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesIn", enabled = true, speed = 1.21, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "zoomFactor", enabled = true, speed = 7, bezier = "quick" })

hl.config({
	dwindle = {
		preserve_split = true,
	},

	master = {
		new_status = "slave",
		new_on_top = true,
	},

	scrolling = {
		direction = "down",
	},

	gestures = {
		workspace_swipe_invert = false,
	},

	misc = {
		force_default_wallpaper = 2, -- Set to 0 or 1 to disable the anime mascot wallpapers
	},
})

hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
hl.gesture({ fingers = 3, direction = "pinch", action = "fullscreen" })

---------------
---- INPUT ----
---------------

hl.config({
	input = {
		kb_layout = "us",
		follow_mouse = 1,
		sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.

		touchpad = {
			natural_scroll = false,
		},
	},
})

hl.device({
	name = "epic-mouse-v1",
	sensitivity = -0.5,
})

-----------------------------
---- SPLIT CONFIG FILES ----
-----------------------------

require("programs")
require("keybinds")
require("windowrules")
