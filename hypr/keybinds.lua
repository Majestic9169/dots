-- Keybindings
local p = require("programs")
local terminal, browser, browser_priv, notes, pdf = p.terminal, p.browser, p.browser_priv, p.notes, p.pdf
local rofi_launcher, wallpaper_launcher, mainMod = p.rofi_launcher, p.wallpaper_launcher, p.mainMod

-- === APPS ===
hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + A", hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + SHIFT + A", hl.dsp.exec_cmd(browser_priv))
hl.bind(mainMod .. " + SHIFT + X", hl.dsp.exec_cmd("pkill -9 waybar || waybar"))
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd(notes))
hl.bind(mainMod .. " + K", hl.dsp.exec_cmd(pdf))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(terminal .. " --class clipse -e clipse"))
-- Super tap (on release): rofi launcher toggle + osync
hl.bind(mainMod .. " + SUPER_L", function()
	hl.exec_cmd("pkill rofi || " .. rofi_launcher)
	hl.exec_cmd("osync")
end, { release = true })

-- === WINDOWS ===
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "maximized" }))
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen_state({ internal = 0, client = 3 }))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo()) -- dwindle
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit")) -- dwindle
hl.bind(mainMod .. " + C", hl.dsp.group.toggle())
hl.bind("ALT + TAB", hl.dsp.group.next(), { repeating = true })
hl.bind("ALT + SHIFT + TAB", hl.dsp.group.prev(), { repeating = true })
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("hyprlock --grace 0"), { locked = true, repeating = true })

-- Resize with mainMod + SHIFT + arrows / hjkl
hl.bind(mainMod .. " + SHIFT + Right", hl.dsp.window.resize({ x = 30, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + Left", hl.dsp.window.resize({ x = -30, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + Up", hl.dsp.window.resize({ x = 0, y = -30, relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + Down", hl.dsp.window.resize({ x = 0, y = 30, relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.resize({ x = 30, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.resize({ x = -30, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.resize({ x = 0, y = -30, relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.resize({ x = 0, y = 30, relative = true }), { repeating = true })

-- Special workspaces
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + W", hl.dsp.workspace.toggle_special("special"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.window.move({ workspace = "special:special" }))

-- === SYSTEM ===
hl.bind(mainMod .. " + Delete", hl.dsp.exit())
hl.bind("F5", hl.dsp.exec_cmd('asusctl profile next && notify-send "$(asusctl profile get)"'))
hl.bind(mainMod .. " + Escape", hl.dsp.exec_cmd("loginctl poweroff"))

-- === WALLPAPER ===
hl.bind(mainMod .. " + X", hl.dsp.exec_cmd("~/.config/my-scripts/swww-randomwall.sh"))
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(wallpaper_launcher), { release = true })

-- === MEDIA ===
hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("pw-volume change +5%; pkill -RTMIN+8 waybar"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd("pw-volume change -5%; pkill -RTMIN+8 waybar"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMute",
	hl.dsp.exec_cmd("pw-volume mute toggle; pkill -RTMIN+8 waybar"),
	{ locked = true, repeating = true }
)
hl.bind("F9", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
hl.bind("F10", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("F12", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })

-- === SCREENSHOTS / RECORDING ===
hl.bind(
	"INSERT",
	hl.dsp.exec_cmd('grim -g "$(slurp)" - | swappy -f - -o ~/Pictures/"swappy-$(date)".png'),
	{ locked = true }
)
hl.bind("SHIFT + INSERT", hl.dsp.exec_cmd("grimblast --notify save area"), { locked = true })
hl.bind("ALT + P", hl.dsp.exec_cmd("grimblast --notify copy active"), { locked = true })
hl.bind("ALT + SHIFT + P", hl.dsp.exec_cmd("grimblast --notify save active"), { locked = true })
hl.bind("code:107", hl.dsp.exec_cmd("grimblast --notify copy screen"), { locked = true })
hl.bind("SHIFT + code:107", hl.dsp.exec_cmd("grimblast --notify save screen"), { locked = true })
hl.bind(mainMod .. " + O", hl.dsp.exec_cmd("~/.config/my-scripts/wf-record.sh"))
hl.bind(
	mainMod .. " + U",
	hl.dsp.exec_cmd(
		'gpu-screen-recorder -w region -region "$(slurp -f %Wx%H+%X+%Y)" -o "$HOME/Videos/recording_$(date +%H-%M-%S).mp4"'
	)
)
hl.bind(mainMod .. " + SHIFT + U", hl.dsp.exec_cmd("pkill -f gpu-screen-recorder"))

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + TAB", hl.dsp.focus({ direction = "down" }))

-- Workspaces: mainMod + [0-9] switch, + SHIFT move, + ALT move silently
for i = 1, 10 do
	local key = i % 10 -- 10 maps to key 0
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
	hl.bind(mainMod .. " + ALT + " .. key, hl.dsp.window.move({ workspace = i, follow = false }))
end

hl.bind(mainMod .. " + period", hl.dsp.focus({ workspace = "r+1" }), { repeating = true })
hl.bind(mainMod .. " + comma", hl.dsp.focus({ workspace = "r-1" }), { repeating = true })

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })
