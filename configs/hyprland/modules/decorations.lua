-----------------------
---- Decoration ----
-----------------------
--https://wiki.hypr.land/Configuring/Basics/Variables/
hl.config({
	general = {
		gaps_in = 5,
		gaps_out = 8,

		border_size = 1,

		col = {
			active_border = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },
			inactive_border = "rgba(595959aa)",
		},

		resize_on_border = true,
		--  https://wiki.hypr.land/Configuring/Advanced-and-Cool/Tearing/
		allow_tearing = false,

		layout = "scrolling",
	},

	decoration = {
		rounding = 1,
		rounding_power = 2,

		active_opacity = 1,
		inactive_opacity = 1.0,

		shadow = {
			enabled = true,
			range = 10,
			render_power = 3,
			color = 0xee1a1a1a,
		},

		blur = {
			enabled = true,
			size = 8,
			passes = 2,
			vibrancy = 0.1696,
		},
		-- motion_blur = { enabled = true, samples = 7 },
	},

	animations = {
		enabled = true,
		--workspace_wraparound = true,
	},
	dwindle = {
		preserve_split = true, -- You probably want this
	},
	master = {
		new_status = "master",
	},
	scrolling = {
		fullscreen_on_one_column = true,
	},
})
