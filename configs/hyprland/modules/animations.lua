-- =========================================================================
-- Spring Definitions
-- =========================================================================
--ported by ai and im too lazy to organize it or whatever
hl.curve("niri_ws_switch", {
	type = "spring",
	mass = 1,
	stiffness = 400,
	dampening = 40,
})

hl.curve("niri_win_open", {
	type = "spring",
	mass = 1,
	stiffness = 500,
	dampening = 42.48,
})

hl.curve("niri_win_close", {
	type = "spring",
	mass = 1,
	stiffness = 600,
	dampening = 48.99,
})

hl.curve("niri_general_move", {
	type = "spring",
	mass = 1,
	stiffness = 500,
	dampening = 44.72,
})

hl.curve("niri_ui_popups", {
	type = "spring",
	mass = 1,
	stiffness = 600,
	dampening = 36.74,
})

-- =========================================================================
-- Animation Rules
-- =========================================================================

-- Workspaces
hl.animation({
	leaf = "workspaces",
	enabled = true,
	speed = 1.0,
	spring = "niri_ws_switch",
	style = "slidevert",
})

-- Window Opening
hl.animation({
	leaf = "windowsIn",
	enabled = true,
	speed = 1.0,
	spring = "niri_win_open",
	style = "popin 80%",
})

-- Window Closing

hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.49, bezier = "linear", style = "popin 87%" })

-- Window Movement / Resize
hl.animation({
	leaf = "windowsMove",
	enabled = true,
	speed = 1.0,
	spring = "niri_general_move",
})

-- Layer UI Elements (Notifications, Popups, Overlays)
hl.animation({
	leaf = "layersIn",
	enabled = true,
	speed = 1.0,
	spring = "niri_ui_popups",
})

hl.animation({
	leaf = "layersOut",
	enabled = true,
	speed = 1.0,
	spring = "niri_general_move",
})
-- Disable popup and context menu animations globally
hl.animation({
	leaf = "fadePopupsIn",
	enabled = false,
})

--anim disables
hl.animation({
	leaf = "fadePopupsOut",
	enabled = false,
})

hl.layer_rule({
	match = { namespace = "^(noctalia.*)$" },
	no_anim = true,
})

hl.layer_rule({
	match = { namespace = "snappy-switcher" },
	--no_anim = true,
})
