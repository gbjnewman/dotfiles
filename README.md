# Dotfiles

Personal configuration and small utilities for Linux and Windows.

## Layout

| Directory | Contents |
| --- | --- |
| `applications/` | Fastfetch |
| `editors/` | Vim and Neovim |
| `multiplexers/` | tmux |
| `rss/` | RSS reader configuration (Newsboat) |
| `shells/` | Bash |
| `system/` | systemd and X11 |
| `terminals/` | Alacritty and WezTerm |
| `utilities/` | Executable scripts installed under `~/.local/bin` |
| `windows/` | Command Prompt setup and Windows-specific helpers |

## Linux setup

Clone the repository to `~/repos/github/dotfiles`, install GNU Stow, and run these commands from the repository root:

```sh
stow -d shells -t "$HOME" bash
stow -d terminals -t "$HOME" alacritty wezterm
stow -d editors -t "$HOME" vim neovim
stow -d multiplexers -t "$HOME" tmux
stow -d applications -t "$HOME" fastfetch
stow -d rss -t "$HOME" newsboat
stow -d system -t "$HOME" systemd x
stow -d utilities -t "$HOME" bin
```

Each package mirrors its home-relative paths. GNU Stow creates the links into your home directory.

Neovim uses the shared Vim runtime in `editors/vim/.vim`.

## Windows

Windows-specific helpers are kept in `windows/` and are not GNU Stow packages.

- **Command Prompt:** Start CMD with `cmd.exe /k "C:\path\to\dotfiles\windows\cmd\cmdsetup.bat"`. See [Windows CMD setup](windows/cmd/README.md).
- **Neovim:** Run `windows\neovim\symlink.bat` to link the repository configuration into `%LOCALAPPDATA%\nvim`.
- **WezTerm:** Run `windows\wezterm\symlink.bat` to link the repository configuration to `%USERPROFILE%\.wezterm.lua`.

The WezTerm configuration defaults to `%USERPROFILE%\repos\github\dotfiles`. Set the `DOTFILES_ROOT` environment variable if the repository is elsewhere.
