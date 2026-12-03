local wezterm = require 'wezterm'

local config = wezterm.config_builder()

config.color_scheme = 'GruvboxDarkHard'

-- Configure CMD only on Windows. Other platforms use WezTerm's default shell.
if wezterm.target_triple:find('windows') then
    local home = os.getenv('USERPROFILE')

    if home then
        config.default_prog = {
            'cmd.exe',
            '/k',
            home .. '/repos/github/dotfiles/windows/cmd/cmdsetup.bat',
        }
    else
        wezterm.log_error('USERPROFILE is not set; cannot locate the dotfiles CMD setup script.')
    end
end

return config
