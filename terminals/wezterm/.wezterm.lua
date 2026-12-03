local wezterm = require 'wezterm'

local config = wezterm.config_builder()

config.color_scheme = 'GruvboxDarkHard'

-- Use DOTFILES_ROOT when set; otherwise use the standard clone location.
local home = os.getenv('USERPROFILE') or os.getenv('HOME')
local dotfiles_root = os.getenv('DOTFILES_ROOT')

if not dotfiles_root and home then
    dotfiles_root = home .. '/repos/github/dotfiles'
end

if dotfiles_root then
    config.default_prog = {
        'cmd.exe',
        '/k',
        'call "' .. dotfiles_root .. '/windows/cmd/cmdsetup.bat"',
    }
end

return config
