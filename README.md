# Dotfiles

Personal configuration and small utilities for Linux and Windows.

## Layout

| Directory | Contents |
| --- | --- |
| `bin/` | Personal executable commands |
| `editors/nvim/` | Neovim configuration |
| `editors/vim/` | Vim configuration and runtime files |
| `fastfetch/` | Fastfetch configuration |
| `multiplexers/tmux/` | tmux configuration |
| `rss/newsboat/` | Newsboat configuration and feeds |
| `shells/bash/` | Bash configuration |
| `system/systemd/` | systemd user services |
| `system/x11/` | X11 startup configuration |
| `terminals/alacritty/` | Alacritty configuration and themes |
| `terminals/wezterm/` | WezTerm configuration |
| `windows/` | Windows-specific configuration and helpers |

The repository is organised by topic. Configuration files are kept close to the application they belong to; their repository paths do not need to mirror their eventual locations in your home directory.

## Installation

There is no required installation tool. The configurations can be linked manually or installed with GNU Stow.

### Optional GNU Stow installation

Install GNU Stow separately, then run:

```sh
./install-stow.sh
```

The installer maps each package to its actual destination. It checks every package for conflicts before creating any links. It does not install software, change system settings or require root privileges.

| Repository package | Destination |
| --- | --- |
| `editors/vim` | `~/.vim/` |
| `editors/nvim` | `~/.config/nvim/` |
| `fastfetch/` | `~/.config/fastfetch/` |
| `multiplexers/tmux` | `~/.tmux.conf` |
| `rss/newsboat` | `~/.newsboat/` |
| `shells/bash` | `~/.bashrc`, `~/.bash_profile` |
| `system/systemd` | `~/.config/systemd/user/` |
| `system/x11` | `~/.xinitrc` |
| `terminals/alacritty` | `~/.config/alacritty/` |
| `terminals/wezterm` | `~/.wezterm.lua` |
| `bin/` | `~/bin/` |

For example, to install only Neovim manually with Stow:

```sh
stow --dir=editors --target="$HOME/.config/nvim" nvim
```

Neovim uses the shared Vim runtime in `editors/vim/`.

## Windows

Windows-specific helpers are kept in `windows/` and are not GNU Stow packages.

- **Command Prompt:** Start CMD with `cmd.exe /k "C:\path\to\dotfiles\windows\cmd\cmdsetup.bat"`. See [Windows CMD setup](windows/cmd/README.md).
- **Neovim:** Run `windows\neovim\symlink.bat` to link `editors\nvim` into `%LOCALAPPDATA%\nvim`.
- **WezTerm:** Run `windows\wezterm\symlink.bat` to link `terminals\wezterm\.wezterm.lua` to `%USERPROFILE%\.wezterm.lua`.

The WezTerm configuration defaults to `%USERPROFILE%\repos\github\dotfiles`. Set the `DOTFILES_ROOT` environment variable if the repository is elsewhere.
