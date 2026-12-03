# Dotfiles

Personal configuration and small utilities for Linux and Windows.

## Layout

| Directory | Contents |
| --- | --- |
| `applications/` | Fastfetch |
| `bin/` | Personal executable commands |
| `editors/` | Vim and Neovim |
| `multiplexers/` | tmux |
| `rss/` | RSS reader configuration (Newsboat) |
| `shells/` | Bash |
| `system/` | systemd and X11 |
| `terminals/` | Alacritty and WezTerm |
| `windows/` | Command Prompt setup and Windows-specific helpers |

## Installation

There is no required installation tool. Use the configurations you need and link them to their expected locations in your home directory.

The directory layout is deliberately compatible with GNU Stow, but Stow is optional.

### Optional GNU Stow setup

If you choose to use Stow, run these commands from the repository root:

```sh
stow -d shells -t "$HOME" bash
stow -d terminals -t "$HOME" alacritty wezterm
stow -d editors -t "$HOME" vim neovim
stow -d multiplexers -t "$HOME" tmux
stow -d applications -t "$HOME" fastfetch
stow -d rss -t "$HOME" newsboat
stow -d system -t "$HOME" systemd x
stow -d . -t "$HOME/bin" bin
```

Each package mirrors its target-relative paths. For example, the `bin` package links its commands into `~/bin`.

Neovim uses the shared Vim runtime in `editors/vim/.vim`.

## Windows

Windows-specific helpers are kept in `windows/` and are not GNU Stow packages.

- **Command Prompt:** Start CMD with `cmd.exe /k "C:\path\to\dotfiles\windows\cmd\cmdsetup.bat"`. See [Windows CMD setup](windows/cmd/README.md).
- **Neovim:** Run `windows\neovim\symlink.bat` to link the repository configuration into `%LOCALAPPDATA%\nvim`.
- **WezTerm:** Run `windows\wezterm\symlink.bat` to link the repository configuration to `%USERPROFILE%\.wezterm.lua`.

The WezTerm configuration defaults to `%USERPROFILE%\repos\github\dotfiles`. Set the `DOTFILES_ROOT` environment variable if the repository is elsewhere.
