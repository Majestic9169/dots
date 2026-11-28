-------------------
---- AUTOSTART ----
-------------------

hl.on("hyprland.start", function()
	hl.exec_cmd("awww-daemon && swww-randomwall.sh")
	-- hl.exec_cmd("clipse -listen")
	-- hl.exec_cmd("dunst")
	hl.exec_cmd("dbus-update-activation-environment --systemd --all")
	-- hl.exec_cmd("waybar")
	-- hl.exec_cmd("sleep 3 && asusctl profile set Quiet")
	hl.exec_cmd("wlsunset -t 3000 -S $(date +%H:%M)")
	hl.exec_cmd("noctalia")
	hl.exec_cmd("xhost +SI:localuser:root")
	-- Audio stack
	-- hl.exec_cmd("pipewire")
	-- hl.exec_cmd("wireplumber")
	-- hl.exec_cmd("pipewire-pulse")
	-- hl.exec_cmd("[ ! -s ~/.config/mpd/mpd.pid ] && mpd ~/.config/mpd/mpd.conf")
end)
