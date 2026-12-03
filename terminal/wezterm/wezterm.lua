local wezterm = require 'wezterm'

local config = wezterm.config_builder()

config.color_scheme = 'GruvboxDarkHard'

config.default_prog = {
	'cmd.exe',
	'/k',
	'C:/Users/bjame/repos/github/dotfiles/cmd/bat/alias.bat',
}

return config
