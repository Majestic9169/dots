-- Keybindings
local mainMod = "SUPER"
local noctCall = "noctalia msg "
local launchPrefix = "uwsm app -- "

------------------
-- === WINDOWS ===
------------------

-- Window Manipulation
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + D", hl.dsp.window.fullscreen({ mode = 1 }))
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen())
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen_state({ internal = 0, client = 3 }))
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo()) -- dwindle
hl.bind(mainMod .. " + C", hl.dsp.group.toggle())

-- Move focus
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + TAB", hl.dsp.exec_cmd(noctCall .. "window-switcher"))
hl.bind("ALT + TAB", hl.dsp.window.cycle_next())

-- Workspaces: mainMod + [0-9] switch, + SHIFT move, + ALT move silently
for i = 1, NUM_WPM do
	local key = i % 10 -- 10 maps to key 0
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
	hl.bind(mainMod .. " + ALT + " .. key, hl.dsp.window.move({ workspace = i, follow = false }))
end

-- Workspaces: move left right
hl.bind(mainMod .. " + period", hl.dsp.focus({ workspace = "r+1" }), { repeating = true })
hl.bind(mainMod .. " + comma", hl.dsp.focus({ workspace = "r-1" }), { repeating = true })
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag())
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize())
hl.bind(mainMod .. " + SHIFT + Up", hl.dsp.window.move({ direction = "u" }))
hl.bind(mainMod .. " + SHIFT + Right", hl.dsp.window.move({ direction = "r" }))
hl.bind(mainMod .. " + SHIFT + Left", hl.dsp.window.move({ direction = "l" }))
hl.bind(mainMod .. " + SHIFT + Down", hl.dsp.window.move({ direction = "d" }))

-- Resize with mainMod + SHIFT + arrows / hjkl
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.resize({ x = 30, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.resize({ x = -30, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.resize({ x = 0, y = -30, relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.resize({ x = 0, y = 30, relative = true }), { repeating = true })

-- Special workspaces
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + W", hl.dsp.workspace.toggle_special("special"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.window.move({ workspace = "special:special" }))

-- Zoom
local function zoomfunction(value)
	local zoomvalue = hl.get_config("cursor:zoom_factor")
	if (zoomvalue + value) > 3.0 then
		hl.config({ cursor = { zoom_factor = 3.0 } })
	elseif (zoomvalue + value) < 1.0 then
		hl.config({ cursor = { zoom_factor = 1.0 } })
	else
		hl.config({ cursor = { zoom_factor = zoomvalue + value } })
	end
end
hl.bind(mainMod .. " + Minus", function()
	zoomfunction(-0.3)
end, { repeating = true })
hl.bind(mainMod .. " + Plus", function()
	zoomfunction(0.3)
end, { repeating = true })

--# Zoom with keypad
hl.bind(mainMod .. " + code:82", function()
	zoomfunction(-0.3)
end, { repeating = true })
hl.bind(mainMod .. " + code:86", function()
	zoomfunction(0.3)
end, { repeating = true })

------------------
-- === LAUCHER ===
------------------

-- === APPS ===
hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd(launchPrefix .. TERMINAL))
hl.bind(mainMod .. " + A", hl.dsp.exec_cmd(launchPrefix .. BROWSER))
hl.bind(mainMod .. " + SHIFT + A", hl.dsp.exec_cmd(launchPrefix .. BROWSER_PRIV))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(noctCall .. "panel-toggle clipboard")) -- clipboard
hl.bind("CONTROL + SHIFT + ESCAPE", hl.dsp.exec_cmd(launchPrefix .. TERMINAL .. " -e btop")) -- task manager
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd(LOCKSCREEN), { locked = true, repeating = true }) -- lockscreen
hl.bind(mainMod .. " + Z", hl.dsp.exec_cmd(noctCall .. "settings-toggle")) -- settings
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(noctCall .. "panel-toggle control-center")) -- command center
hl.bind(mainMod .. " + Slash", hl.dsp.exec_cmd(noctCall .. "panel-toggle launcher /emo")) -- emojis

-- Super tap (on release): rofi launcher toggle + osync
hl.bind(mainMod .. " + SUPER_L", function()
	hl.exec_cmd(noctCall .. "panel-toggle launcher")
end, { release = true })

-- -------------
-- === SYSTEM ===
-- -------------

-- hl.bind(mainMod .. " + Escape", hl.dsp.exec_cmd("loginctl poweroff"))
hl.bind(mainMod .. " + Escape", hl.dsp.exec_cmd(noctCall .. "panel-toggle session"))

-- -----------------
-- === WALLPAPER ===
-- -----------------

hl.bind(mainMod .. " + X", hl.dsp.exec_cmd("swww-randomwall.sh"))
-- hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(wallpaper_launcher), { release = true })

-- === MEDIA ===
-- hl.bind( "XF86AudioRaiseVolume", hl.dsp.exec_cmd("pw-volume change +5%; pkill -RTMIN+8 waybar"), { locked = true, repeating = true })
-- hl.bind( "XF86AudioLowerVolume", hl.dsp.exec_cmd("pw-volume change -5%; pkill -RTMIN+8 waybar"), { locked = true, repeating = true })
-- hl.bind( "XF86AudioMute", hl.dsp.exec_cmd("pw-volume mute toggle; pkill -RTMIN+8 waybar"), { locked = true, repeating = true })
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(noctCall .. "volume-up"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(noctCall .. "volume-down"), { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd(noctCall .. "volume-mute"), { locked = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd(noctCall .. "mic-mute"), { locked = true })

-- hl.bind("F9", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
-- hl.bind("F10", hl.dsp.exec_cmd("playerctl next"), { locked = true })
-- hl.bind("F12", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("F9", hl.dsp.exec_cmd(noctCall .. "media previous"), { locked = true })
hl.bind("F10", hl.dsp.exec_cmd(noctCall .. "media next"), { locked = true })
hl.bind("F12", hl.dsp.exec_cmd(noctCall .. "media toggle"), { locked = true })

-- hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
-- hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd(noctCall .. "brightness-up"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd(noctCall .. "brightness-down"), { locked = true, repeating = true })

-- === SCREENSHOTS / RECORDING ===
-- hl.bind( "INSERT", hl.dsp.exec_cmd('grim -g "$(slurp)" - | swappy -f - -o ~/Pictures/"swappy-$(date)".png'), { locked = true })
-- hl.bind("SHIFT + INSERT", hl.dsp.exec_cmd("grimblast --notify save area"), { locked = true })
-- hl.bind("ALT + P", hl.dsp.exec_cmd("grimblast --notify copy active"), { locked = true })
-- hl.bind("ALT + SHIFT + P", hl.dsp.exec_cmd("grimblast --notify save active"), { locked = true })
-- hl.bind("code:107", hl.dsp.exec_cmd("grimblast --notify copy screen"), { locked = true })
-- hl.bind("SHIFT + code:107", hl.dsp.exec_cmd("grimblast --notify save screen"), { locked = true })
hl.bind(mainMod .. " + O", hl.dsp.exec_cmd("wf-record.sh"))
hl.bind(
	mainMod .. " + U",
	hl.dsp.exec_cmd(
		'gpu-screen-recorder -w region -region "$(slurp -f %Wx%H+%X+%Y)" -o "$HOME/Videos/recording_$(date +%H-%M-%S).mp4"'
	)
)
hl.bind(mainMod .. " + SHIFT + U", hl.dsp.exec_cmd("pkill -f gpu-screen-recorder"))
-- hl.bind(mainMod .. " + P", hl.dsp.exec_cmd("hyprpicker -a -n"))
hl.bind("Print", hl.dsp.exec_cmd(noctCall .. "screenshot-region"))
hl.bind(mainMod .. " + Print", hl.dsp.exec_cmd(noctCall .. "screenshot-fullscreen"))

-- Theming and Wallpaper
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd(noctCall .. "panel-toggle wallpaper"))
