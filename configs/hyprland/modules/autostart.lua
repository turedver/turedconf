-------------------
---- AUTOSTART ----
-------------------

hl.on("hyprland.start", function()
	hl.exec_cmd("noctalia")
	hl.exec_cmd("systemctl --user start hyprpolkitagent")
	hl.exec_cmd("mpris-proxy") --for bluetooth earphone controls
	hl.exec_cmd("snappy-switcher --daemon")
	hl.exec_cmd("hyprpm reload")
	hl.exec_cmd("lan-mouse daemon")
	--hl.exec_cmd("fcitx5 -d") --japanese input with mozc
end)
