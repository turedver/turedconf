---------------------
---- KEYBINDINGS ----
---------------------
--im sooooo bored//october 10 2026 23:42
local terminal = "kitty"
local fileManager = "dolphin"
local browser = "helium-browser"
--local editor = "codium"  --rip vscodium
local editor = "kitty nvim"
local mainMod = "SUPER"
local ipc = "noctalia msg "

----------------------------------------
-- apps/session
----------------------------------------

hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.exec_cmd(terminal, { float = true, move = { 350, 170 } }))
hl.bind(mainMod .. " + W", hl.dsp.window.close())
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + O", hl.dsp.exec_cmd(editor))
hl.bind(mainMod .. " + ESCAPE", hl.dsp.exec_cmd("kitty btop"))

hl.bind(mainMod .. " + semicolon", hl.dsp.exec_cmd(ipc .. " session lock"))
hl.bind(
	mainMod .. " + M",
	hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'")
)

----------------------------------------
-- shell panels
----------------------------------------

hl.bind(mainMod .. " + grave", hl.dsp.exec_cmd(ipc .. "panel-toggle control-center"))
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(ipc .. "panel-toggle control-center media"))
--hl.bind(mainMod .. " + G", hl.dsp.exec_cmd(ipc .. "panel-toggle control-center calendar"))
hl.bind(mainMod .. " + SHIFT + ESCAPE", hl.dsp.exec_cmd(ipc .. "panel-toggle control-center system"))

hl.bind("ALT + SPACE", hl.dsp.exec_cmd(ipc .. "panel-toggle launcher"))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(ipc .. "panel-toggle launcher"))
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd(ipc .. "panel-toggle noctalia/notes:panel"))
hl.bind(mainMod .. " + A", hl.dsp.exec_cmd(ipc .. "panel-toggle session"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd(ipc .. "screenshot-region"))
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd(ipc .. "panel-toggle clipboard"))
--wallpaper
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd(ipc .. "plugin yngwe/wallpaperCarousel:service all toggle"))
hl.bind(mainMod .. " + SHIFT + C", hl.dsp.exec_cmd(ipc .. "panel-toggle wallpaper"))
hl.bind(mainMod .. " + CONTROL + C", hl.dsp.exec_cmd(ipc .. "panel-toggle noctalia/mpvpaper:picker"))

----------------------------------------
-- window/layout
----------------------------------------

--mode
hl.bind(mainMod .. " + X", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ action = "toggle" }))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())

--resize/move w mouse
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

--hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit")) -- dwindle only

--layout
hl.bind(mainMod .. " + I", hl.dsp.submap("layout"))
hl.define_submap("layout", function()
	hl.bind("1", function()
		hl.config({ ["general.layout"] = "dwindle" })
		hl.dispatch(hl.dsp.submap("reset"))
	end)
	hl.bind("2", function()
		hl.config({ ["general.layout"] = "scrolling" })
		hl.dispatch(hl.dsp.submap("reset"))
	end)
	hl.bind("3", function()
		hl.config({ ["general.layout"] = "master" })
		hl.dispatch(hl.dsp.submap("reset"))
	end)
	hl.bind("4", function()
		hl.config({ ["general.layout"] = "monocle" })
		hl.dispatch(hl.dsp.submap("reset"))
	end)
	hl.bind("escape", hl.dsp.submap("reset"))
end)

hl.bind("ALT+SHIFT+H", hl.dsp.window.resize({ x = -30, y = 0, relative = true }), { repeating = true })
hl.bind("ALT+SHIFT+L", hl.dsp.window.resize({ x = 30, y = 0, relative = true }), { repeating = true })
hl.bind("ALT+SHIFT+J", hl.dsp.window.resize({ x = 0, y = 30, relative = true }), { repeating = true })
hl.bind("ALT+SHIFT+K", hl.dsp.window.resize({ x = 0, y = -30, relative = true }), { repeating = true })

----------------------------------------
-- desktop management
----------------------------------------

hl.bind(mainMod .. " + D", function()
	hl.plugin.scrolloverview.overview("toggle all")
end)

--"maximize"
local maximized_workspaces = {}

hl.bind(mainMod .. " + SHIFT + F", function()
	local current_ws = tostring(hl.get_active_workspace().id)

	if maximized_workspaces[current_ws] then
		hl.workspace_rule({
			workspace = current_ws,
			gaps_in = 5,
			gaps_out = 8,
			border_size = 1,
		})
		maximized_workspaces[current_ws] = nil
	else
		hl.workspace_rule({
			workspace = current_ws,
			gaps_in = 0,
			gaps_out = { top = 0, bottom = 0, left = 0, right = 0 },
			border_size = 0,
		})
		maximized_workspaces[current_ws] = true
	end
	hl.exec_scheduled_prop_refresh_immediately()
end)

--bar autohide
local autohide = false
local bar_reserve = false
hl.bind(mainMod .. " + SHIFT + D", function()
	if autohide == false and bar_reserve == false then
		hl.dispatch(hl.dsp.exec_cmd(ipc .. "bar-auto-hide-set on"))
		hl.dispatch(hl.dsp.exec_cmd(ipc .. "bar-reserve-toggle"))
		bar_reserve = true
	else
		hl.dispatch(hl.dsp.exec_cmd(ipc .. "bar-auto-hide-set off"))
		hl.dispatch(hl.dsp.exec_cmd(ipc .. "bar-reserve-toggle"))
		autohide = false
		bar_reserve = false
	end
end)

--swap and move
local swapKeys = {
	{ dir = "left", vim = "h", arrow = "left" },
	{ dir = "right", vim = "l", arrow = "right" },
}

local moveKeys = {
	{ dir = "left", vim = "j", arrow = "down" },
	{ dir = "right", vim = "k", arrow = "up" },
}

for _, k in ipairs(swapKeys) do
	local action = hl.dsp.window.swap({ direction = k.dir })
	hl.bind(mainMod .. " + SHIFT + " .. k.vim, action)
	hl.bind(mainMod .. " + SHIFT + " .. k.arrow, action)
end

for _, k in ipairs(moveKeys) do
	local action = hl.dsp.window.move({ direction = k.dir })
	hl.bind(mainMod .. " + SHIFT + " .. k.vim, action)
	hl.bind(mainMod .. " + SHIFT + " .. k.arrow, action)
end

----------------------------------------
-- movement
----------------------------------------

--alt tab
hl.bind("ALT + Tab", hl.dsp.exec_cmd("snappy-switcher next --mod alt"))

local function focus_or_cycle(direction, cycle_dispatcher)
	local layout = hl.get_config("general.layout")
	if layout == "monocle" then
		hl.dispatch(hl.dsp.layout(cycle_dispatcher))
	else
		hl.dispatch(hl.dsp.focus({ direction = direction }))
	end
end

--focus switch
hl.bind(mainMod .. " + left", function()
	focus_or_cycle("left", "cycleprev")
end)
hl.bind(mainMod .. " + right", function()
	focus_or_cycle("right", "cyclenext")
end)
hl.bind(mainMod .. " + up", function()
	focus_or_cycle("up", "cycleprev")
end)
hl.bind(mainMod .. " + down", function()
	focus_or_cycle("down", "cyclenext")
end)

hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
--workspaces
for i = 1, 10 do
	local key = i % 10 -- 10 maps to key 0
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

--workspace 4 with s
hl.bind(mainMod .. " + S", hl.dsp.focus({ workspace = 4 }))
hl.bind(mainMod .. " + CTRL + S", hl.dsp.window.move({ workspace = 4 }))

--scratchpad workspace
--hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("scratch"))
--hl.bind(mainMod .. " + CTRL + S", hl.dsp.window.move({ workspace = "special:scratch" }))

--Music workspace
--not actually music just random special workspace but im too lazy to change it okayyyyy
hl.bind(mainMod .. " + G", hl.dsp.workspace.toggle_special("music"))
hl.bind(mainMod .. " + SHIFT + G", hl.dsp.window.move({ workspace = "special:music" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

----------------------------------------
-- gestures (touchpad)
----------------------------------------

hl.gesture({
	fingers = 3,
	direction = "vertical",
	action = "workspace",
})

----------------------------------------
-- misc
----------------------------------------

--volume/brightness
hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 2%+"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 2%-"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMicMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
	{ locked = true, repeating = true }
)
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd(ipc .. "brightness-up 5"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd(ipc .. "brightness-down 5"), { locked = true, repeating = true })

--zoom
local MAX_ZOOM = 100
local MIN_ZOOM = 1
local ZOOM_TOGGLE_FACTOR = 1.5

---@param offset number|nil
---@return nil
local function zoom(offset)
	local current = hl.get_config("cursor.zoom_factor")
	if offset ~= nil then
		current = current + offset
	elseif current ~= MIN_ZOOM then
		current = MIN_ZOOM
	else
		current = ZOOM_TOGGLE_FACTOR
	end
	current = math.max(MIN_ZOOM, math.min(MAX_ZOOM, current))
	hl.config({ cursor = { zoom_factor = current } })
end

--hl.bind(mainMod .. " + Z", zoom)
hl.bind(mainMod .. " + equal", function()
	zoom(0.5)
end, { repeating = true })
hl.bind(mainMod .. " + minus", function()
	zoom(-0.5)
end, { repeating = true })

-- Requires playerctl
--[[hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true }) ]]
