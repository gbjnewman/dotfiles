# Dotfiles

Personal configurations and small utilities for Linux and Windows.

## What's included

- **Editors:** Vim and Neovim, sharing a Vim runtime
- **Terminals:** WezTerm and Alacritty
- **Shell and multiplexer:** Bash and tmux
- **Desktop and system:** X11, systemd and Fastfetch
- **RSS:** Newsboat
- **Windows:** Command Prompt, Neovim and WezTerm setup
- **Utilities:** Personal commands in `bin/` and scripts in `scripts/`

## Linux

Install [GNU Stow](https://www.gnu.org/software/stow/), then run this from the repository:

```sh
./install-stow.sh
```

The installer links the configurations to their usual locations in your home directory.

## Windows

- **Command Prompt:** Run `call "C:\path\to\dotfiles\windows\cmd\cmdsetup.bat"` in an existing CMD window. See [the CMD setup notes](windows/cmd/README.md) for details.
- **Neovim:** Run `windows\neovim\symlink.bat` to link the configuration into `%LOCALAPPDATA%\nvim`.
- **WezTerm:** Run `windows\wezterm\symlink.bat` to link the configuration to `%USERPROFILE%\.wezterm.lua`.

The WezTerm configuration expects the repository at `%USERPROFILE%\repos\github\dotfiles`.
