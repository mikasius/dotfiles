local wezterm = require 'wezterm'

return {
	-- Default shell (uncomment to use fish by default)
	default_prog = {"/usr/bin/fish", "-l"},

	-- Disable tab bar.
	enable_tab_bar = false,

	-- Window settings.
	window_background_opacity = 0.95,
	window_padding = {
		left = 5,
		right = 5,
		top = 5,
		bottom = 0,
	},

	-- Font config.
	font = wezterm.font("FiraCode Nerd Font"),
	font_size = 10,

	-- Color scheme.
	color_scheme = "nord",

	-- System utility.
	term = "wezterm",

	-- Working dir.
	default_cwd = "~/projects",

	-- Hotkeys for pane navigation (tmux-like)
	keys = {
		-- Split panes
		{
			key = '-',
			mods = 'CTRL|SHIFT',
			action = wezterm.action.SplitVertical { domain = 'CurrentPaneDomain' }
		},
		{
			key = '\\',
			mods = 'CTRL|SHIFT',
			action = wezterm.action.SplitHorizontal { domain = 'CurrentPaneDomain' }
		},
		-- Navigate panes
		{
			key = 'h',
			mods = 'CTRL|SHIFT',
			action = wezterm.action.ActivatePaneDirection 'Left'
		},
		{
			key = 'j',
			mods = 'CTRL|SHIFT',
			action = wezterm.action.ActivatePaneDirection 'Down'
		},
		{
			key = 'k',
			mods = 'CTRL|SHIFT',
			action = wezterm.action.ActivatePaneDirection 'Up'
		},
		{
			key = 'l',
			mods = 'CTRL|SHIFT',
			action = wezterm.action.ActivatePaneDirection 'Right'
		},
		-- Close pane
		{
			key = 'x',
			mods = 'CTRL|SHIFT',
			action = wezterm.action.CloseCurrentPane { confirm = false }
		},
	},
}
