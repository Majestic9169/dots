-- Window rules
local p = require("programs")
local terminal, browser = p.terminal, p.browser

--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

hl.window_rule({
	name = "xwayland-video-bridge-fixes",
	match = { class = "xwaylandvideobridge" },

	no_initial_focus = true,
	no_focus = true,
	no_anim = true,
	no_blur = true,
	max_size = "1 1",
	opacity = "0.0",
})

hl.window_rule({
	-- Ignore maximize requests from all apps.
	name = "suppress-maximize-events",
	match = { class = ".*" },

	suppress_event = "maximize",
})

hl.window_rule({
	-- Fix some dragging issues with XWayland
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
	name = "move-hyprland-run",
	match = { class = "hyprland-run" },

	move = "20 monitor_h-120",
	float = true,
})

hl.window_rule({
	name = "terminal-opacity",
	match = { class = terminal },

	opacity = "0.85",
})

hl.window_rule({
	name = "browser-pip",
	match = { class = browser, title = "Picture-in-Picture" },

	float = true,
})

hl.window_rule({
	name = "browser-opacity",
	match = { class = browser },

	opacity = "0.95 0.95",
})

hl.window_rule({
	name = "clipse",
	match = { class = "clipse" },

	center = true,
	float = true,
	size = "622 522",
	opacity = "0.8",
})

hl.window_rule({
	name = "nvim-opacity",
	match = { title = ".*Nvim.*" },

	opacity = "0.9",
})

hl.window_rule({
	name = "cava-no-blur",
	match = { title = "cava" },

	no_blur = true,
})
