# Dotfiles

Personal configuration and small utilities for Linux and Windows.

## Layout

| Directory | Contents |
| --- | --- |
| `bin/` | Personal executable commands |
| `editors/` | Vim and Neovim |
| `fastfetch/` | Fastfetch configuration |
| `multiplexers/` | tmux |
| `rss/` | RSS reader configuration (Newsboat) |
| `shells/` | Bash |
| `system/` | systemd and X11 |
| `terminals/` | Alacritty and WezTerm |
| `windows/` | Command Prompt setup and Windows-specific helpers |

Each topic directory contains the files at their destination-relative paths. There are no extra per-application package directories.

## Installation

There is no required installation tool. Use the configurations you need and link them to their expected locations in your home directory.

The layout is compatible with GNU Stow, but Stow is optional.

### Optional GNU Stow installation

Install GNU Stow separately, then run:

```sh
./install-stow.sh
```

The script checks for conflicts before creating links. It links the topic directories into `$HOME` and links the contents of `bin/` into `$HOME/bin`. It does not install packages, change system settings or require root privileges.

To run Stow manually from the repository root:

```sh
stow -d . -t "$HOME" editors fastfetch multiplexers rss shells system terminals
stow -d . -t "$HOME/bin" bin
```

Neovim uses the shared Vim runtime in `editors/.vim`.

## Windows

Windows-specific helpers are kept in `windows/` and are not GNU Stow packages.

- **Command Prompt:** Start CMD with `cmd.exe /k "C:\path\to\dotfiles\windows\cmd\cmdsetup.bat"`. See [Windows CMD setup](windows/cmd/README.md).
- **Neovim:** Run `windows\neovim\symlink.bat` to link the repository configuration into `%LOCALAPPDATA%\nvim`.
- **WezTerm:** Run `windows\wezterm\symlink.bat` to link the repository configuration to `%USERPROFILE%\.wezterm.lua`.

The WezTerm configuration defaults to `%USERPROFILE%\repos\github\dotfiles`. Set the `DOTFILES_ROOT` environment variable if the repository is elsewhere.
